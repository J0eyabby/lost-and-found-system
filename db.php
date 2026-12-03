<?php
declare(strict_types=1);

require_once __DIR__ . "/config.php";

// Prevent PHP from exposing database connection warnings.
mysqli_report(MYSQLI_REPORT_OFF);

try {
    $conn = new mysqli(
        $host,
        $username,
        $password,
        $database,
        $port
    );

    if ($conn->connect_errno) {
        throw new RuntimeException($conn->connect_error);
    }

    if (!$conn->set_charset("utf8mb4")) {
        throw new RuntimeException($conn->error);
    }

} catch (Throwable $e) {
    error_log("Database connection error: " . $e->getMessage());

    http_response_code(500);
    exit("Database connection failed. Please try again later.");
}

/**
 * Check whether a database table contains a column.
 */
function dbHasColumn(
    mysqli $connection,
    string $table,
    string $column
): bool {

    $table = preg_replace('/[^A-Za-z0-9_]/', '', $table);
    $column = preg_replace('/[^A-Za-z0-9_]/', '', $column);

    if ($table === "" || $column === "") {
        return false;
    }

    $stmt = $connection->prepare(
        "SHOW COLUMNS FROM `$table` LIKE ?"
    );

    if (!$stmt) {
        return false;
    }

    $stmt->bind_param("s", $column);

    if (!$stmt->execute()) {
        $stmt->close();
        return false;
    }

    $result = $stmt->get_result();
    $exists = $result && $result->num_rows > 0;

    $stmt->close();

    return $exists;
}
