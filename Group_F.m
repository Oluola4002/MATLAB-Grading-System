function runGradingSystem()

    function [grade, points] = computeGradePoint(score, units)
        % Define the scale for grading
        A = 5.00; % Distinction
        B = 4.00; % Very Good
        C = 3.00; % Good
        D = 2.00; % Fair
        E = 1.00; % Pass
        F = 0.00; % Fail

        if score >= 70
            grade = A;  % Distinction
        elseif score >= 60
            grade = B;  % Very Good
        elseif score >= 50
            grade = C;  % Good
        elseif score >= 45
            grade = D;  % Fair
        elseif score >= 40
            grade = E;  % Pass
        else
            grade = F;  % Fail
        end

        % Calculate points
        points = grade * units;
    end

    % Lagos State University LIDC
    fprintf('Welcome to the Lagos State University \n');
    fprintf('Lagos State Information Data Center (LIDC)\n\n');

    % Prompt input for Matric No
    matricNo = input('Enter your Matric No: ', 's');

    % Prompt input for Password
    password = input('Enter your Password: ', 's');

    % In a real application, you would validate the Matric No and Password

    % Display forget password
    fprintf('\nForget Password? Please contact the administration.\n');

    % Display login
    fprintf('Login successful. Welcome, %s!\n\n', matricNo);

    name = input('Enter your name: ', 's');
    department = input('Enter your department: ', 's');

    % Display check results
    fprintf('\nHello, %s! Here are your results:\n', name);
    fprintf('Department: %s\n', department);

    fprintf('Mode of Entry: UME\n');
    fprintf('Year of Entry: 2021/2022\n');
    fprintf('Academic Semester(s) Without Deferment:');
    fprintf('Semester(s) Deferred:');

    % Initialize cumulative calculations
    CTNU = 0; % Cumulative total number of units
    CTNUP = 0; % Cumulative total number of units passed
    CTCP = 0; % Cumulative total credit points

    % Initialize array to store failed courses for each level
    failedCourses = cell(5, 2); % Rows represent levels, columns represent semesters

    % Initialize array to store outstanding courses till the final year
    outstandingCoursesFinalYear = {};

    % Loop through each level from 100 to 500
    for level = 1:5
        fprintf('\n\n');

        % Loop through each semester
        for semester = 1:2 % Two semesters in a year
            fprintf('%d LEVEL %d SEMESTER:::\n', level * 100, semester);
            fprintf('------------------------------------------------------------------------------------------------\n');
            fprintf('Course Code  Units  Type  Grade  Points\n');
            fprintf('------------------------------------------------------------------------------------------------\n');

            % Initialize semester course details
            semesterCourses = {}; % Array to store course details

            % Prompt input for the total number of courses for the semester
            while true
                % Prompt input for the total number of courses for the semester
                numCourses = input(sprintf('Enter the number of courses for Level %d Semester %d: ', level * 100, semester));

                % Check if the total number of units is within the allowed range
                totalUnits = 0;
                for i = 1:numCourses
                    while true
                        courseUnits = input(sprintf('Enter units for Course %d: ', i));
                        if courseUnits >= 1 && courseUnits <= 6
                            totalUnits = totalUnits + courseUnits;
                            break;
                        else
                            fprintf('Units for each course must be between 1 and 6.\n');
                        end
                    end
                end

                if totalUnits >= 18 && totalUnits <= 26
                    % Break the loop if the total number of units is valid
                    break;
                else
                    % Display a warning message and prompt for input again
                    fprintf('Total number of units must be between 18 and 26.\n');
                end
            end

            % Loop through each course
            for i = 1:numCourses
                % Gather information for each course
                fprintf('\nCourse %d:\n', i);
                courseCode = input('  Course Code: ', 's');
                courseUnits = input('  Course Units: ');
                courseType = input('  Course Type (C for compulsory, R for required, E for elective): ', 's');
                score = input('  Your score (0-100): ');

                % Convert courseType to uppercase
                courseType = upper(courseType);

                % Compute the grade point for the course
                [grade, points] = computeGradePoint(score, courseUnits);

                % Update cumulative calculations
                CTNU = CTNU + courseUnits;
                if score > 0
                    CTNUP = CTNUP + courseUnits;
                end
                CTCP = CTCP + points;

                % Store course details
                semesterCourses = [semesterCourses; {courseCode, courseUnits, courseType, grade, points}];

                % Check if the course is a failed compulsory course and not the final year
                if score == 0 && strcmp(courseType, 'C') && (level < 5 || (level == 5 && semester == 2))
                    % Store failed compulsory course for reentry in the next level
                    failedCourses{level, semester} = [failedCourses{level, semester}; {courseCode, courseUnits}];
                end
            end

            % Display course details including outstanding courses
            for j = 1:size(semesterCourses, 1)
                fprintf('%s  %d  %s  %.2f  %.2f\n', semesterCourses{j, 1}, semesterCourses{j, 2}, semesterCourses{j, 3}, semesterCourses{j, 4}, semesterCourses{j, 5});
            end

            % Calculate semester summary
            semesterTNU = sum(cell2mat(semesterCourses(:, 2))); % Total number of units
            semesterTCP = sum(cell2mat(semesterCourses(:, 5))); % Total credit points
            semesterGP = sum(cell2mat(semesterCourses(:, 5))); % Total grade points

            % Display semester summary
            fprintf('TNU: %d TCP: %.2f GP: %.2f CGPA: %.2f\n', semesterTNU, semesterTCP, semesterGP, semesterGP / semesterTNU);
            fprintf('Summary: CTNUP: %d CGPA: %.2f Good Standing\n\n', CTNUP, CTCP / CTNU);

            % Check if there are failed compulsory courses
            if ~isempty(failedCourses{level, semester}) && (level < 5 || (level == 5 && semester == 2))
                % Display failed compulsory courses for reentry
                fprintf('Failed Compulsory Courses for Reentry in Level %d Semester %d:\n', level * 100, semester);
                for k = 1:size(failedCourses{level, semester}, 1)
                    fprintf('%s (%d units)\n', failedCourses{level, semester}{k, 1}, failedCourses{level, semester}{k, 2});
                    % Accumulate outstanding courses till the final year
                    outstandingCoursesFinalYear = [outstandingCoursesFinalYear; {failedCourses{level, semester}{k, 1}, failedCourses{level, semester}{k, 2}}];
                end
                % Prompt for reentry of failed compulsory courses
                fprintf('Please reenter the failed compulsory courses before proceeding with Level %d Semester %d.\n', level * 100, semester);
                input('Press Enter to continue...');
                fprintf('\n\n');
            end
        end
    end

    % Display cumulative summary
    fprintf('\nCumulative Summary:\n');
    fprintf('CTNUP: %d\n', CTNUP);
    fprintf('CGPA: %.2f', CTCP / CTNU);
    if CTCP / CTNU <= 1.5
        fprintf(' (Warning)\n');
    else
        fprintf(' (Good Standing)\n');
    end

    % Calculate cumulative GPA
    CGPA = CTCP / CTNU;

    % Determine class of degree
    if CGPA >= 4.5
        class = 'First Class';
    elseif CGPA >= 3.5
        class = 'Second Class Upper';
    elseif CGPA >= 2.5
        class = 'Second Class Lower';
    elseif CGPA >= 1.5
        class = 'Third Class';
    else
        class = 'Pass';
    end

    % Display class of degree
    fprintf('\nClass of Degree: %s\n', class);
    
    % Display outstanding courses till final year
    if ~isempty(outstandingCoursesFinalYear)
        fprintf('Outstanding Compulsory Courses Till Final Year:\n');
        for k = 1:size(outstandingCoursesFinalYear, 1)
            fprintf('%s (%d units)\n', outstandingCoursesFinalYear{k, 1}, outstandingCoursesFinalYear{k, 2});
        end
    end
    
    runGradingSystem();
    
end
