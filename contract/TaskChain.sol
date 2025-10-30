// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
 * @title TaskChain Certificates
 * @dev A simple contract to store and verify education-related certificates on-chain.
 * Beginner-friendly — no constructor inputs, just basic storage logic.
 */

contract TaskChainCertificates {
    
    // Structure to store certificate details
    struct Certificate {
        string studentName;
        string courseName;
        string issuedBy;
        uint256 issueDate;
    }

    // Mapping: certificate ID => Certificate details
    mapping(uint256 => Certificate) public certificates;

    // Counter to track total certificates
    uint256 public certificateCount;

    // Event triggered when a new certificate is added
    event CertificateAdded(uint256 certificateId, string studentName, string courseName);

    /*
     * @dev Adds a new certificate to the blockchain
     * @param _studentName Name of the student
     * @param _courseName Name of the course
     * @param _issuedBy Issuer of the certificate (college/institution)
     */
    function addCertificate(
        string memory _studentName,
        string memory _courseName,
        string memory _issuedBy
    ) public {
        certificateCount++;
        certificates[certificateCount] = Certificate(
            _studentName,
            _courseName,
            _issuedBy,
            block.timestamp
        );

        emit CertificateAdded(certificateCount, _studentName, _courseName);
    }

    /*
     * @dev Returns details of a specific certificate
     * @param _id The ID of the certificate
     */
    function getCertificate(uint256 _id)
        public
        view
        returns (string memory, string memory, string memory, uint256)
    {
        Certificate memory cert = certificates[_id];
        return (cert.studentName, cert.courseName, cert.issuedBy, cert.issueDate);
    }
}

