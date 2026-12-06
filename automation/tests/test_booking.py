
import requests
import pytest

BASE_URL = "https://restful-booker.herokuapp.com"
TIMEOUT = 15


@pytest.fixture(scope="module")
def api():
    session = requests.Session()
    session.headers.update({
        "Accept": "application/json",
        "Content-Type": "application/json"
    })
    yield session
    session.close()


def test_health_check(api):
    response = api.get(f"{BASE_URL}/ping", timeout=TIMEOUT)

    assert response.status_code == 201
    assert response.elapsed.total_seconds() < 5


def test_authentication(api):
    response = api.post(
        f"{BASE_URL}/auth",
        json={"username": "admin", "password": "password"},
        timeout=TIMEOUT
    )

    assert response.status_code == 200
    assert "token" in response.json()


def test_booking_lifecycle(api):
    # Create a booking
    booking_data = {
        "firstname": "QA",
        "lastname": "Assessment",
        "totalprice": 250,
        "depositpaid": True,
        "bookingdates": {
            "checkin": "2026-12-10",
            "checkout": "2026-12-12"
        },
        "additionalneeds": "Breakfast"
    }

    create_response = api.post(
        f"{BASE_URL}/booking",
        json=booking_data,
        timeout=TIMEOUT
    )

    assert create_response.status_code == 200
    booking_id = create_response.json()["bookingid"]

    try:
        # Retrieve the created booking
        get_response = api.get(
            f"{BASE_URL}/booking/{booking_id}",
            timeout=TIMEOUT
        )

        assert get_response.status_code == 200
        assert get_response.json()["firstname"] == "QA"

        # Authenticate before updating
        auth_response = api.post(
            f"{BASE_URL}/auth",
            json={"username": "admin", "password": "password"},
            timeout=TIMEOUT
        )

        assert auth_response.status_code == 200
        token = auth_response.json()["token"]

        # Update the booking
        updated_data = {
            **booking_data,
            "firstname": "UpdatedQA"
        }

        update_response = api.put(
            f"{BASE_URL}/booking/{booking_id}",
            json=updated_data,
            headers={"Cookie": f"token={token}"},
            timeout=TIMEOUT
        )

        assert update_response.status_code == 200
        assert update_response.json()["firstname"] == "UpdatedQA"

        # Delete the booking
        delete_response = api.delete(
            f"{BASE_URL}/booking/{booking_id}",
            headers={"Cookie": f"token={token}"},
            timeout=TIMEOUT
        )

        assert delete_response.status_code == 201

        # Verify deletion
        verify_response = api.get(
            f"{BASE_URL}/booking/{booking_id}",
            timeout=TIMEOUT
        )

        assert verify_response.status_code == 404

    finally:
        # Cleanup if the test fails before deletion
        api.delete(
            f"{BASE_URL}/booking/{booking_id}",
            headers={"Cookie": f"token={token}"} if "token" in locals() else {},
            timeout=TIMEOUT
        )
