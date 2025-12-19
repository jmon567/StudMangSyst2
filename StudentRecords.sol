// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title StudentRecords
 * @dev A smart contract to manage student data using Structs and Enums.
 */
contract StudentRecords {

    // ============================
    // 1. Enum Definition
    // ============================
    
    /**
     * @dev Enum representing the various educational stages.
     * Enums restrict the variable to one of the predefined values.
     * Under the hood, these are stored as uint8 (0, 1, 2, 3, 4).
     */
    enum Grade { 
        Kindergarten, 
        Primary, 
        Secondary, 
        HighSchool, 
        College 
    }

    // ============================
    // 2. Struct Definition
    // ============================

    /**
     * @dev Struct to hold all relevant details for a single student.
     * This groups complex data types into a single custom type.
     */
    struct Student {
        uint256 id;             // Unique identifier
        string name;            // Student's name
        uint8 age;              // Age (uint8 is sufficient for age 0-255)
        Grade grade;            // The Enum defined above
        address studentAddress; // Ethereum wallet address of the student
    }

    // ============================
    // 3. State Variables
    // ============================

    /**
     * @dev A mapping to store students associated with their unique ID.
     * Key (uint256): The student ID.
     * Value (Student): The Student struct containing the data.
     * We keep this private to control access via functions.
     */
    mapping(uint256 => Student) private students;

    /**
     * @dev A mapping to keep track of used IDs to prevent overwriting data.
     */
    mapping(uint256 => bool) private idExists;

    // ============================
    // 4. Functions
    // ============================

    /**
     * @notice Adds a new student record to the contract.
     * @dev The _name string requires 'memory' location as it is a reference type.
     * @param _id The unique identifier for the student.
     * @param _name The full name of the student.
     * @param _age The age of the student.
     * @param _grade The grade level (passed as the Enum type or uint8 index).
     * @param _address The Ethereum wallet address associated with the student.
     */
    function addStudent(
        uint256 _id, 
        string memory _name, 
        uint8 _age, 
        Grade _grade, 
        address _address
    ) public {
        // Validation: Ensure this ID hasn't been used yet to prevent overwriting.
        require(!idExists[_id], "Error: Student ID already exists.");

        // Create a new Student struct instance.
        // We assign the inputs to the struct properties.
        Student memory newStudent = Student({
            id: _id,
            name: _name,
            age: _age,
            grade: _grade,
            studentAddress: _address
        });

        // Store the struct in the mapping.
        students[_id] = newStudent;

        // Mark the ID as existing.
        idExists[_id] = true;
    }

    /**
     * @notice Retrieves student details by their ID.
     * @param _id The unique identifier of the student to retrieve.
     * @return name The name of the student.
     * @return age The age of the student.
     * @return grade The grade level of the student.
     * @return studentAddress The wallet address of the student.
     */
    function getStudent(uint256 _id) public view returns (string memory, uint8, Grade, address) {
        // Validation: Ensure the student actually exists before returning data.
        require(idExists[_id], "Error: Student not found.");

        // Retrieve the student struct from storage.
        Student storage s = students[_id];

        // Return the specific properties requested.
        return (s.name, s.age, s.grade, s.studentAddress);
    }
}