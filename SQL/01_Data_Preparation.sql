-- =====================================================
-- Cyclistic Bike-Share Analysis
-- Script: 01_Data_Preparation.sql
-- Purpose: Document SQL data preparation operations
-- Database: BikeData
-- =====================================================
-- =====================================================
-- DATA PREPARATION OVERVIEW
-- =====================================================
-- Dataset: Cyclistic bike-share trip data
-- Final table: dbo.bike_rides
-- Total records in final table: 5,620,533
--
-- Data preparation included:
-- - Importing the monthly source datasets into SQL Server
-- - Preparing and cleaning the data
-- - Creating analytical fields used in the analysis
-- =====================================================
-- =====================================================
-- INSPECT FINAL DATASET STRUCTURE
-- =====================================================

SELECT TOP 5 *
FROM dbo.bike_rides;