//
//  IMDBTests.swift
//  APIServiceTests
//
//  Created by Zain Ali on 6/19/22.
//

import XCTest
@testable import IMDB

class APIServiceTests: XCTestCase {
    
    override func setUp() {
        super.setUp()
        apiService = APIService()
    }
    
    override func tearDown() {
        sut = nil
        super.tearDown()
    }
    
    func testGetMovies() {
        let expect = XCTestExpectation(description: "callback")
        APIService.shared.getMovies(searchText: "horror")
        
        wait(for: [expect], timeout: 3.1)
    }
    
}
