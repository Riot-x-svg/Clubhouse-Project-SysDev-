<?php
echo "<h2>Database Connection Test</h2>";

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "clubhouse";

try {
    $conn = new mysqli($servername, $username, $password, $dbname);
    $conn->set_charset("utf8");
    
    echo "<p style='color: green;'>✓ Database connection successful!</p>";
    echo "<p>Server: " . $conn->host_info . "</p>";
    echo "<p>Database: clubhouse</p>";
    
    $result = $conn->query("SELECT DATABASE() as current_db");
    if ($result) {
        $row = $result->fetch_assoc();
        echo "<p>Current database: " . $row['current_db'] . "</p>";
    }
} catch (mysqli_sql_exception $e) {
    echo "<p style='color: red;'>✗ Database connection failed. Please ensure XAMPP MySQL service is running.</p>";
}

echo "<p><strong>Note:</strong> Delete this test file after verifying the connection works.</p>";
?>