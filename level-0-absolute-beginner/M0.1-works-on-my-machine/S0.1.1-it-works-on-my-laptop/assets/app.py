def handle_request(route):
    match route.split("/"):
        case [""]:
            return "Welcome to the home page."
        case ["users"]:
            return "Listing all users."
        case ["users", user_id]:
            return f"Showing user {user_id}."
        case _:
            return "404 Not Found."

if __name__ == "__main__":
    print("=== Ravi's App ===")
    print(handle_request(""))
    print(handle_request("users"))
    print(handle_request("users/42"))
    print(handle_request("unknown/path"))
