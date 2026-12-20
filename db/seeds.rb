# Create sample study groups
g1 = StudyGroup.create!(title: "Ruby Basics", description: "Learn Ruby programming")
g2 = StudyGroup.create!(title: "Web Dev", description: "Rails web development group")

# Create sample students
s1 = Student.create!(name: "Alice Smith", email: "alice@example.com")
s2 = Student.create!(name: "Bob Johnson", email: "bob@example.com")
s3 = Student.create!(name: "Charlie Brown", email: "charlie@example.com")

# Many‑to‑many assign students into groups
s1.study_groups << g1
s2.study_groups << g1
s2.study_groups << g2
s3.study_groups << g2

puts "✅ Seed data created: 2 groups, 3 students with group assignments."
