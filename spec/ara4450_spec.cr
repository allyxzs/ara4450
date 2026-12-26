require "spec"
require "../src/ara4450"

describe Ara4450 do
  it "identifies itself in three languages" do
    Ara4450.summary("en").should contain("ARA 4450")
    Ara4450.summary("pt").should contain("ARA 4450")
    Ara4450.summary("es").should contain("ARA 4450")
  end

  it "has ideas in EN, PT and ES" do
    Ara4450::IDEAS.size.should eq(4)
    Ara4450::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4450.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4450::Task.new("a", true), Ara4450::Task.new("b")]
    Ara4450.tasks_done(tasks).should eq(1)
    guests = [Ara4450::Guest.new("Ana", 1, true), Ara4450::Guest.new("Bob", 2)]
    Ara4450.confirmed_count(guests).should eq(1)
    Ara4450.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4450.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4450::Moment.new("20:00", "toast"), Ara4450::Moment.new("19:00", "arrival")]
    Ara4450.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4450.search_ideas("", "en").size.should eq(4)
    Ara4450.privacy_note("en").should contain("device")
    Ara4450.privacy_note("pt").should contain("aparelho")
    Ara4450.privacy_note("es").should contain("dispositivo")
  end
end
