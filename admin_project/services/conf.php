<?php

class CONF {

    /* Flag for demo version */
    public $DEMO_VERSION = false;

    /* Database Configuration */
    public $DB_SERVER   = "localhost";      // Database server
    public $DB_USER     = "root";           // Database username (use 'root' for default XAMPP setup)
    public $DB_PASSWORD = "";               // Database password (empty for default XAMPP setup)
    public $DB_NAME     = "test";     // Name of your database

    /* Email Configuration */
    public $SMTP_SSL    = false;            // Set to true if using SSL for email

    /* Security Code */
    public $SECURITY_CODE = "8V06LupAaMBLtQqyqTxmcN42nn27FlejvaoSM3zXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX";
    // Replace this with a secure alphanumeric code for API security.

    /* Method to get database connection */
    public function getConnection() {
        $conn = new mysqli($this->DB_SERVER, $this->DB_USER, $this->DB_PASSWORD, $this->DB_NAME);
        if ($conn->connect_error) {
            die("Connection failed: " . $conn->connect_error);
        }
        return $conn;
    }
}

?>
