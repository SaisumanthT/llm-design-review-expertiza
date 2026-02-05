# Design Principles Analysis Report

## Pull Request Information

| Property | Value |
|----------|-------|
| **Repository** | expertiza/expertiza |
| **PR Number** | #2933 |
| **Title** | E2500 refactor student teams functionality |
| **Author** | sweekar52 |
| **URL** | [https://github.com/expertiza/expertiza/pull/2933](https://github.com/expertiza/expertiza/pull/2933) |
| **State** | open |
| **Merged** | No |

## Summary

| Metric | Count |
|--------|-------|
| Files Analyzed | 97 |
| Files with Violations | 21 |
| Total Violations | 38 |
| Violations in Changed Code | 38 |
| High Severity Violations | 19 |

### Violations by Design Principle

| Principle | Count |
|-----------|-------|
| Information Expert | 32 |
| Single Responsibility Principle | 4 |
| Overuse of Class Methods | 1 |
| Interface Segregation Principle | 1 |

## Detailed Findings

### app/controllers/assessment360_controller.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### app/controllers/grades_controller.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/controllers/invitations_controller.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### app/controllers/join_team_requests_controller.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### app/controllers/lottery_controller.rb

**Status:** modified
**Changes:** +3 / -3

#### 1. Information Expert

- **Class/Module:** `LotteryController`
- **Line:** 85
- **Confidence:** 75%
- **Reason:** Method `create_new_teams_for_bidding_response` manipulates external state 8 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def create_new_teams_for_bidding_response(teams, assignment, users_bidding_info)
    teams.each do |user_ids|
      if assignment.auto_assign_mentor
        new_team = MentoredTeam.create_team_with_users(assignment.id, user_ids)
      else
        new_team = AssignmentTeam.create_team_with_users(assignment.id, user_ids)
```

### app/controllers/pair_programming_controller.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### app/controllers/participants_controller.rb

**Status:** modified
**Changes:** +5 / -5

#### 1. Information Expert

- **Class/Module:** `ParticipantsController`
- **Line:** 205
- **Confidence:** 63%
- **Reason:** Method `get_user_info` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def get_user_info(team_participant, assignment)
    user = {}
    user[:name] = team_participant.name
    user[:fullname] = team_participant.fullname
    # set by default
    permission_granted = false
```

#### 2. Information Expert

- **Class/Module:** `ParticipantsController`
- **Line:** 221
- **Confidence:** 63%
- **Reason:** Method `get_signup_topics_for_assignment` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def get_signup_topics_for_assignment(assignment_id, team_info, team_id)
    signup_topics = SignUpTopic.where('assignment_id = ?', assignment_id)
    if signup_topics.any?
      has_topics = true
      signup_topics.each do |signup_topic|
        signup_topic.signed_up_teams.each do |signed_up_team|
```

### app/controllers/popup_controller.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### app/controllers/review_mapping_controller.rb

**Status:** modified
**Changes:** +10 / -10

#### 1. Information Expert

- **Class/Module:** `ReviewMappingController`
- **Line:** 54
- **Confidence:** 100%
- **Reason:** Method `add_reviewer` manipulates external state 12 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def add_reviewer
    assignment = Assignment.find(params[:id])
    topic_id = params[:topic_id]
    user_id = User.where(name: params[:user][:name]).first.id
    # If instructor want to assign one student to review his/her own artifact,
    # it should be counted as "self-review" and we need to make /app/views/submitted_content/_selfreview.html.erb work.
```

#### 2. Information Expert

- **Class/Module:** `ReviewMappingController`
- **Line:** 344
- **Confidence:** 100%
- **Reason:** Method `automatic_review_mapping` manipulates external state 19 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def automatic_review_mapping
    assignment_id = params[:id].to_i
    assignment = Assignment.find(params[:id])
    participants = AssignmentParticipant.where(parent_id: params[:id].to_i).to_a.select(&:can_review).shuffle!
    teams = AssignmentTeam.where(parent_id: params[:id].to_i).to_a.shuffle!
    max_team_size = Integer(params[:max_team_size]) # Assignment.find(assignment_id).max_team_size
```

#### 3. Information Expert

- **Class/Module:** `ReviewMappingController`
- **Line:** 515
- **Confidence:** 100%
- **Reason:** Method `peer_review_strategy` manipulates external state 40 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def peer_review_strategy(assignment_id, review_strategy, participants_hash)
    teams = review_strategy.teams
    participants = review_strategy.participants
    num_participants = participants.size

    teams.each_with_index do |team, iterator|
```

### app/controllers/sign_up_sheet_controller.rb

**Status:** modified
**Changes:** +6 / -6

#### 1. Information Expert

- **Class/Module:** `SignUpSheetController`
- **Line:** 290
- **Confidence:** 100%
- **Reason:** Method `delete_signup_as_instructor` manipulates external state 16 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def delete_signup_as_instructor
    # find participant using assignment using team and topic ids
    team = Team.find(params[:id])
    assignment = Assignment.find(team.parent_id)
    user = TeamsParticipant.find_by(team_id: team.id).user
    participant = AssignmentParticipant.find_by(user_id: user.id, parent_id: assignment.id)
```

#### 2. Information Expert

- **Class/Module:** `SignUpSheetController`
- **Line:** 424
- **Confidence:** 69%
- **Reason:** Method `switch_original_topic_to_approved_suggested_topic` manipulates external state 7 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def switch_original_topic_to_approved_suggested_topic
    assignment = AssignmentParticipant.find(params[:id]).assignment
    team_id = TeamsParticipant.team_id(assignment.id, session[:user].id)

    # Tmp variable to store topic id before change
    original_topic_id = SignedUpTeam.topic_id(assignment.id.to_i, session[:user].id)
```

### app/controllers/student_teams_controller.rb

**Status:** modified
**Changes:** +8 / -8

#### 1. Information Expert

- **Class/Module:** `StudentTeamsController`
- **Line:** 122
- **Confidence:** 75%
- **Reason:** Method `remove_participant` manipulates external state 8 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def remove_participant
    # remove the record from teams_participants table
    team_participant = TeamsParticipant.where(team_id: params[:team_id], user_id: student.user_id)
    remove_team_participant(team_participant)
    # if your old team does not have any members, delete the entry for the team
    if TeamsParticipant.where(team_id: params[:team_id]).empty?
```

### app/controllers/suggestion_controller.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### app/controllers/teams_controller.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### app/controllers/teams_participants_controller.rb

**Status:** added
**Changes:** +71 / -0

#### 1. Single Responsibility Principle

- **Class/Module:** `TeamsParticipantsController`
- **Line:** 1
- **Confidence:** 67%
- **Reason:** Class has 8 methods (limit: 7). Consider splitting responsibilities.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Heuristic analysis indicates the class may have multiple responsibilities.

**Suggestion:** Consider extracting related methods into separate classes (e.g., Service Objects, Query Objects).

**Code Context:**
```ruby
class TeamsParticipantsController
  # 8 methods defined
  # Methods: index, new, create, destroy, delete_selected, ...
end
```

#### 2. Single Responsibility Principle

- **Class/Module:** `TeamsParticipantsController`
- **Line:** 1
- **Confidence:** 77%
- **Reason:** Class has 8 instance variables (limit: 6). Too much state suggests multiple responsibilities.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Heuristic analysis indicates the class may have multiple responsibilities.

**Suggestion:** Review the class responsibilities and consider splitting into focused classes.

**Code Context:**
```ruby
# Instance variables: @assignmen, @team, @teams_participant, @assignment, @teams_participants, @member
```

#### 3. Information Expert

- **Class/Module:** `TeamsParticipantsController`
- **Line:** 17
- **Confidence:** 100%
- **Reason:** Method `create` manipulates external state 12 times vs 4 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def create
    user = User.find_by(name: join_params[:user_name])
    unless user
      flash.now[:error] = "No user found with name #{join_params[:user_name].inspect}"
      return render :new, status: :unprocessable_entity
    end
```

### app/controllers/teams_users_controller.rb

**Status:** removed
**Changes:** +0 / -112

> No design principle violations detected.

### app/controllers/users_controller.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/helpers/assignment_helper.rb

**Status:** modified
**Changes:** +3 / -3

#### 1. Information Expert

- **Class/Module:** `AssignmentHelper`
- **Line:** 78
- **Confidence:** 81%
- **Reason:** Method `get_data_for_list_submissions` manipulates external state 9 times vs 1 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def get_data_for_list_submissions(team)
    teams_participants = TeamsParticipant.where(team_id: team.id)
    topic = SignedUpTeam.where(team_id: team.id).first.try :topic
    topic_identifier = topic.try :topic_identifier
    topic_name = topic.try :topic_name
    users_for_curr_team = []
```

### app/helpers/manage_team_helper.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### app/helpers/review_mapping_helper.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### app/helpers/sign_up_sheet_helper.rb

**Status:** modified
**Changes:** +7 / -7

#### 1. Information Expert

- **Class/Module:** `SignUpSheetHelper`
- **Line:** 33
- **Confidence:** 94%
- **Reason:** Method `get_intelligent_topic_row` manipulates external state 11 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def get_intelligent_topic_row(topic, selected_topics, max_team_size = 3)
    row_html = ''
    if selected_topics.present?
      selected_topics.each do |selected_topic|
        row_html = if (selected_topic.topic_id == topic.id) && !selected_topic.is_waitlisted
                     '<tr bgcolor="yellow">'
```

#### 2. Information Expert

- **Class/Module:** `SignUpSheetHelper`
- **Line:** 59
- **Confidence:** 100%
- **Reason:** Method `render_participant_info` manipulates external state 15 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def render_participant_info(topic, assignment, participants)
    html = ''
    if participants.present?
      chooser_present = false
      participants.each do |participant|
        next unless topic.id == participant.topic_id
```

### app/helpers/teams_participants_helper.rb

**Status:** added
**Changes:** +2 / -0

> No design principle violations detected.

### app/helpers/teams_users_helper.rb

**Status:** removed
**Changes:** +0 / -2

> No design principle violations detected.

### app/mailers/mail_worker.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/models/assignment.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/models/assignment_participant.rb

**Status:** modified
**Changes:** +5 / -5

#### 1. Information Expert

- **Class/Module:** `AssignmentParticipant`
- **Line:** 171
- **Confidence:** 100%
- **Reason:** Method `review_file_path` manipulates external state 12 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def review_file_path(response_map_id = nil, participant = nil)
    if response_map_id.nil?
      return if participant.nil?

      no_team_path = assignment.path + '/' + participant.name.parameterize(separator: '_') + '_review'
      return no_team_path if participant.team.nil?
```

### app/models/assignment_team.rb

**Status:** modified
**Changes:** +6 / -6

#### 1. Information Expert

- **Class/Module:** `AssignmentTeam`
- **Line:** 212
- **Confidence:** 69%
- **Reason:** Method `team` manipulates external state 7 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.team(participant)
    return nil if participant.nil?

    team = nil
    teams_participants = TeamsParticipant.where(user_id: participant.user_id)
    return nil unless teams_participants
```

### app/models/cake.rb

**Status:** modified
**Changes:** +2 / -2

#### 1. Information Expert

- **Class/Module:** `Cake`
- **Line:** 107
- **Confidence:** 69%
- **Reason:** Method `get_answers_for_teammatereview` manipulates external state 7 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def get_answers_for_teammatereview(team_id, question_id, participant_id, assignment_id, reviewee_id)
    # get the reviewer's team members for the currently answered question
    team_members = Participant.joins(user: :teams_participants).where('teams_participants.team_id in (?) and participants.parent_id in (?)', team_id, assignment_id).ids
    # get the reviewer's ratings for his team members
    Answer.joins([{ response: :response_map }, :question]).where("response_maps.reviewee_id in (?) and response_maps.reviewed_object_id = (?)
      and answer is not null and response_maps.reviewer_id in (?) and answers.question_id in (?) and response_maps.reviewee_id not in (?)", team_members, assignment_id, participant_id, question_id, reviewee_id).to_a
```

### app/models/course_team.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/models/invitation.rb

**Status:** modified
**Changes:** +12 / -12

> No design principle violations detected.

### app/models/mentor_management.rb

**Status:** modified
**Changes:** +2 / -2

#### 1. Information Expert

- **Class/Module:** `MentorManagement`
- **Line:** 43
- **Confidence:** 69%
- **Reason:** Method `assign_mentor` manipulates external state 7 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.assign_mentor(assignment_id, team_id)
    assignment = Assignment.find(assignment_id)
    team = Team.find(team_id)

    # RuboCop 'use guard clause instead of nested conditionals'
    # return if assignments can't accept mentors
```

### app/models/mentored_team.rb

**Status:** modified
**Changes:** +2 / -2

#### 1. Information Expert

- **Class/Module:** `MentoredTeam`
- **Line:** 4
- **Confidence:** 63%
- **Reason:** Method `add_member` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def add_member(user, _assignment_id = nil)
        raise "The user #{user.name} is already a member of the team #{name}" if user?(user)
    
        can_add_member = false
        unless full?
          can_add_member = true
```

### app/models/participant.rb

**Status:** modified
**Changes:** +3 / -3

#### 1. Information Expert

- **Class/Module:** `Participant`
- **Line:** 58
- **Confidence:** 63%
- **Reason:** Method `force_delete` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def force_delete(maps)
    maps && maps.each(&:destroy)
    if team && (team.teams_participants.length == 1)
      team.delete
    elsif team
      team.teams_participants.each { |teams_participant| teams_participant.destroy if teams_participant.user_id == id }
```

### app/models/review_response_map.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/models/sign_up_sheet.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### app/models/sign_up_topic.rb

**Status:** modified
**Changes:** +1 / -1

#### 1. Information Expert

- **Class/Module:** `SignUpTopic`
- **Line:** 20
- **Confidence:** 63%
- **Reason:** Method `import` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.import(row_hash, session, _id = nil)
    if row_hash.length < 3
      raise ArgumentError, 'The CSV File expects the format: Topic identifier, Topic name, Max choosers, Topic Category (optional), Topic Description (Optional), Topic Link (optional).'
    end

    topic = SignUpTopic.where(topic_name: row_hash[:topic_name], assignment_id: session[:assignment_id]).first
```

### app/models/signed_up_team.rb

**Status:** modified
**Changes:** +6 / -6

#### 1. Information Expert

- **Class/Module:** `SignedUpTeam`
- **Line:** 9
- **Confidence:** 100%
- **Reason:** Method `find_team_participants` manipulates external state 29 times vs 5 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.find_team_participants(assignment_id, ip_address = nil)
    @participants = SignedUpTeam.joins('INNER JOIN sign_up_topics ON signed_up_teams.topic_id = sign_up_topics.id')
                                .select('signed_up_teams.id as id, sign_up_topics.id as topic_id, sign_up_topics.topic_name as name,
                                  sign_up_topics.topic_name as team_name_placeholder, sign_up_topics.topic_name as user_name_placeholder,
                                  signed_up_teams.is_waitlisted as is_waitlisted, signed_up_teams.team_id as team_id')
                                .where('sign_up_topics.assignment_id = ?', assignment_id)
```

#### 2. Information Expert

- **Class/Module:** `SignedUpTeam`
- **Line:** 47
- **Confidence:** 75%
- **Reason:** Method `find_user_signup_topics` manipulates external state 8 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.find_user_signup_topics(assignment_id, team_id)
    SignedUpTeam.joins('INNER JOIN sign_up_topics ON signed_up_teams.topic_id = sign_up_topics.id')
                .select('sign_up_topics.id as topic_id, sign_up_topics.topic_name as topic_name, signed_up_teams.is_waitlisted as is_waitlisted,
                  signed_up_teams.preference_priority_number as preference_priority_number')
                .where('sign_up_topics.assignment_id = ? and signed_up_teams.team_id = ?', assignment_id, team_id)
  end
```

#### 3. Information Expert

- **Class/Module:** `SignedUpTeam`
- **Line:** 55
- **Confidence:** 75%
- **Reason:** Method `release_topics_selected_by_team_for_assignment` manipulates external state 8 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.release_topics_selected_by_team_for_assignment(team_id, assignment_id)
    old_teams_signups = SignedUpTeam.where(team_id: team_id)

    # If the team has signed up for the topic and they are on the waitlist then remove that team from the waitlist.
    unless old_teams_signups.nil?
      old_teams_signups.each do |old_teams_signup|
```

#### 4. Overuse of Class Methods

- **Class/Module:** `SignedUpTeam`
- **Line:** 1
- **Confidence:** 100%
- **Reason:** Class has 8 class methods but only 0 instance method(s). Consider using instance methods for better OO design.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** High ratio of class methods to instance methods suggests procedural design.

**Suggestion:** Consider refactoring to use instance methods with proper object initialization.

**Code Context:**
```ruby
class SignedUpTeam
  # Class methods (8):
  #   def self.find_team_participants
  #   def self.find_team_participants
  #   def self.find_user_signup_topics
  #   def self.release_topics_selected_by_team_for_assignment
  #   def self.topic_id
  #   ... 3 more
```

### app/models/tag_prompt_deployment.rb

**Status:** modified
**Changes:** +3 / -3

#### 1. Information Expert

- **Class/Module:** `TagPromptDeployment`
- **Line:** 13
- **Confidence:** 88%
- **Reason:** Method `get_number_of_taggable_answers` manipulates external state 10 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def get_number_of_taggable_answers(user_id)
    team = Team.joins(:teams_participants).where(team_participants: { parent_id: assignment_id }, user_id: user_id)
    responses = Response.joins(:response_maps).where(response_maps: { reviewed_object_id: assignment.id, reviewee_id: team.id })
    questions = Question.where(questionnaire_id: questionnaire.id, type: question_type)

    unless responses.empty? || questions.empty?
```

### app/models/team.rb

**Status:** modified
**Changes:** +19 / -19

#### 1. Single Responsibility Principle

- **Class/Module:** `Team`
- **Line:** 1
- **Confidence:** 95%
- **Reason:** Class has 27 methods (limit: 7). Consider splitting responsibilities.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Heuristic analysis indicates the class may have multiple responsibilities.

**Suggestion:** Consider extracting related methods into separate classes (e.g., Service Objects, Query Objects).

**Code Context:**
```ruby
class Team
  # 27 methods defined
  # Methods: participants, responses, delete, node_type, author_names, ...
end
```

#### 2. Interface Segregation Principle

- **Class/Module:** `Team`
- **Line:** 1
- **Confidence:** 75%
- **Reason:** Class `Team` exposes 11 public methods (limit: 10). Consider splitting the interface.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Heuristic fallback confirmation based on strong static signals.

**Suggestion:** Extract collaborators and follow the cited principle.

**Code Context:**
```ruby
# Public methods: participants, responses, delete, node_type, author_names, user?...
```

#### 3. Information Expert

- **Class/Module:** `Team`
- **Line:** 80
- **Confidence:** 63%
- **Reason:** Method `add_member` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def add_member(user, _assignment_id = nil)
    raise "The user #{user.name} is already a member of the team #{name}" if user?(user)

    can_add_member = false
    unless full?
      can_add_member = true
```

#### 4. Information Expert

- **Class/Module:** `Team`
- **Line:** 128
- **Confidence:** 100%
- **Reason:** Method `randomize_all_by_parent` manipulates external state 18 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.randomize_all_by_parent(parent, team_type, min_team_size)
    participants = Participant.where(parent_id: parent.id, type: parent.class.to_s + 'Participant', can_mentor: [false, nil])
    participants = participants.sort { rand(-1..1) }
    users = participants.map { |p| User.find(p.user_id) }.to_a
    # find teams still need team members and users who are not in any team
    teams = Team.where(parent_id: parent.id, type: parent.class.to_s + 'Team').to_a
```

#### 5. Information Expert

- **Class/Module:** `Team`
- **Line:** 150
- **Confidence:** 88%
- **Reason:** Method `create_team_from_single_users` manipulates external state 10 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.create_team_from_single_users(min_team_size, parent, team_type, users)
    num_of_teams = users.length.fdiv(min_team_size).ceil
    next_team_member_index = 0
    (1..num_of_teams).to_a.each do |i|
      team = Object.const_get(team_type + 'Team').create(name: 'Team_' + i.to_s, parent_id: parent.id)
      TeamNode.create(parent_id: parent.id, node_object_id: team.id)
```

#### 6. Information Expert

- **Class/Module:** `Team`
- **Line:** 167
- **Confidence:** 81%
- **Reason:** Method `assign_single_users_to_teams` manipulates external state 9 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.assign_single_users_to_teams(min_team_size, parent, teams, users)
    teams.each do |team|
      curr_team_size = Team.size(team.id)
      member_num_difference = min_team_size - curr_team_size
      while member_num_difference > 0
        team.add_member(users.first, parent.id)
```

#### 7. Information Expert

- **Class/Module:** `Team`
- **Line:** 204
- **Confidence:** 63%
- **Reason:** Method `import` manipulates external state 6 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.import(row_hash, id, options, teamtype)
    raise ArgumentError, 'Not enough fields on this line.' if row_hash.empty? || (row_hash[:teammembers].empty? && (options[:has_teamname] == 'true_first' || options[:has_teamname] == 'true_last')) || (row_hash[:teammembers].empty? && (options[:has_teamname] == 'true_first' || options[:has_teamname] == 'true_last'))
    if options[:has_teamname] == 'true_first' || options[:has_teamname] == 'true_last'
      name = row_hash[:teamname].to_s
      team = where(['name =? && parent_id =?', name, id]).first
      team_exists = !team.nil?
```

#### 8. Information Expert

- **Class/Module:** `Team`
- **Line:** 248
- **Confidence:** 81%
- **Reason:** Method `export` manipulates external state 9 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.export(csv, parent_id, options, teamtype)
    if teamtype.is_a?(CourseTeam)
      teams = CourseTeam.where(parent_id: parent_id)
    elsif teamtype.is_a?(AssignmentTeam)
      teams = AssignmentTeam.where(parent_id: parent_id)
    end
```

### app/models/team_user_node.rb

**Status:** modified
**Changes:** +5 / -5

> No design principle violations detected.

### app/models/teams_participant.rb

**Status:** added
**Changes:** +72 / -0

#### 1. Single Responsibility Principle

- **Class/Module:** `TeamsParticipant`
- **Line:** 1
- **Confidence:** 67%
- **Reason:** Class has 8 methods (limit: 7). Consider splitting responsibilities.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Heuristic analysis indicates the class may have multiple responsibilities.

**Suggestion:** Consider extracting related methods into separate classes (e.g., Service Objects, Query Objects).

**Code Context:**
```ruby
class TeamsParticipant
  # 8 methods defined
  # Methods: name, delete, ...
end
```

### app/models/teams_user.rb

**Status:** removed
**Changes:** +0 / -76

> No design principle violations detected.

### app/models/user.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### config/routes.rb

**Status:** modified
**Changes:** +114 / -116

> No design principle violations detected.

### db/migrate/002_initialize_custom.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### db/migrate/019_create_teams_users.rb

**Status:** modified
**Changes:** +7 / -7

> No design principle violations detected.

### db/migrate/066_create_team_user_nodes.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### db/migrate/20121018001330_change_teams_users_to_teams_participants.rb

**Status:** removed
**Changes:** +0 / -8

> No design principle violations detected.

### db/migrate/20131103014327_create_participant_score_views.rb

**Status:** modified
**Changes:** +1 / -1

#### 1. Information Expert

- **Class/Module:** `CreateParticipantScoreViews`
- **Line:** 2
- **Confidence:** 100%
- **Reason:** Method `up` manipulates external state 19 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def self.up
    execute <<-SQL
      CREATE VIEW participant_score_views AS SELECT r.id response_id,s.answer,q.weight,qs.name questionaire_type,qs.max_question_score,t.id as team_id,user_id as participant_id , t.parent_id as assignment_id
 FROM answers s ,responses r, response_maps rm, questions q, questionnaires qs , teams_participants tu , teams t
 WHERE  rm.id = r.map_id AND r.id=s.response_id AND q.id = s.question_id AND qs.id = q.questionnaire_id    AND tu.team_id = rm.reviewee_id   AND tu.team_id = t.id
    SQL
```

### db/migrate/20141111010259_add_index_to_response_maps.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### db/migrate/20141204022200_add_team_index_to_teams_users.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### db/migrate/20150527105416_convert_all_individual_assignments_to_one_member_team_assignments.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### db/migrate/20211110161054_add_duty_id_to_teams_users.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### db/migrate/20220405141744_add_pair_programming_status_to_teams_users.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### db/migrate/20230415194444_add_participant_id_and_populate.rb

**Status:** modified
**Changes:** +6 / -6

#### 1. Information Expert

- **Class/Module:** `AddParticipantIdAndPopulate`
- **Line:** 3
- **Confidence:** 81%
- **Reason:** Method `up` manipulates external state 9 times vs 0 local accesses.
- **Note:** This violation is in code that was changed in this PR

**Analysis:** Method appears to have 'feature envy' - it manipulates external state more than its own.

**Suggestion:** Consider moving this method to the class whose data it primarily uses.

**Code Context:**
```ruby
def up
    add_column :teams_participants, :participant_id, :integer, limit: 4, index: true
    add_foreign_key :teams_participants, :participants
    # firstly, fetch all TeamsUser rows
    teams_participants = TeamsUser.all
    # for each TeamsUser row
```

### db/migrate/20240319000001_rename_teams_users_to_teams_participants.rb

**Status:** added
**Changes:** +15 / -0

> No design principle violations detected.

### db/migrate/20240320000002_add_participant_id_to_teams_participants.rb

**Status:** added
**Changes:** +28 / -0

> No design principle violations detected.

### db/migrate/20240320000003_remove_user_id_from_teams_participants.rb

**Status:** added
**Changes:** +18 / -0

> No design principle violations detected.

### db/migrate/20240320000004_add_fks_to_teams_participants.rb

**Status:** added
**Changes:** +8 / -0

> No design principle violations detected.

### db/migrate_save/020_teams_users.rb

**Status:** modified
**Changes:** +5 / -5

> No design principle violations detected.

### db/schema.rb

**Status:** modified
**Changes:** +10 / -11

> No design principle violations detected.

### spec/controllers/advertise_for_partner_controller_spec.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### spec/controllers/invitations_controller_spec.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### spec/controllers/lottery_controller_spec.rb

**Status:** modified
**Changes:** +12 / -12

> No design principle violations detected.

### spec/controllers/pair_programming_controller_spec.rb

**Status:** modified
**Changes:** +6 / -6

> No design principle violations detected.

### spec/controllers/popup_controller_spec.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### spec/controllers/review_mapping_controller_spec.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### spec/controllers/sign_up_sheet_controller_spec.rb

**Status:** modified
**Changes:** +5 / -5

> No design principle violations detected.

### spec/controllers/student_teams_controller_spec.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### spec/controllers/teams_participants_controller_spec.rb

**Status:** added
**Changes:** +179 / -0

> No design principle violations detected.

### spec/controllers/teams_users_controller_spec.rb

**Status:** removed
**Changes:** +0 / -340

> No design principle violations detected.

### spec/factories/factories.rb

**Status:** modified
**Changes:** +504 / -510

> No design principle violations detected.

### spec/features/airbrake_exception_errors_feature_tests_spec.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### spec/features/assignment_team_member_spec.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### spec/features/bookmark_review_spec.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### spec/features/instructor_do_review_spec.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### spec/features/list_teams_spec.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### spec/features/peer_review_spec.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### spec/features/quiz_spec.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### spec/features/review_mapping_spec.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### spec/features/teams_as_reviewers_spec.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### spec/features/view_team_spec.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### spec/helpers/review_mapping_helper_spec.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### spec/models/assignment_participant_spec.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

### spec/models/assignment_spec.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### spec/models/assignment_team_spec.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### spec/models/cake_spec.rb

**Status:** modified
**Changes:** +4 / -4

> No design principle violations detected.

### spec/models/course_team_spec.rb

**Status:** modified
**Changes:** +3 / -3

> No design principle violations detected.

### spec/models/duty_spec.rb

**Status:** modified
**Changes:** +6 / -6

> No design principle violations detected.

### spec/models/invitation_spec.rb

**Status:** modified
**Changes:** +19 / -19

> No design principle violations detected.

### spec/models/mentor_management_spec.rb

**Status:** modified
**Changes:** +6 / -6

> No design principle violations detected.

### spec/models/participant_spec.rb

**Status:** modified
**Changes:** +6 / -6

> No design principle violations detected.

### spec/models/review_response_map_spec.rb

**Status:** modified
**Changes:** +2 / -2

> No design principle violations detected.

### spec/models/student_task_spec.rb

**Status:** modified
**Changes:** +5 / -5

> No design principle violations detected.

### spec/models/tag_prompt_deployment_spec.rb

**Status:** modified
**Changes:** +9 / -9

> No design principle violations detected.

### spec/models/team_spec.rb

**Status:** modified
**Changes:** +8 / -8

> No design principle violations detected.

### spec/models/teams_participant_spec.rb

**Status:** added
**Changes:** +132 / -0

> No design principle violations detected.

### spec/support/teams_shared.rb

**Status:** modified
**Changes:** +1 / -1

> No design principle violations detected.

---

*Report generated at 2026-02-04T19:15:44-05:00*