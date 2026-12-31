require "spec_helper"

describe Wref::Implementations::IdClassUnique do
  it_should_behave_like "wref" unless RUBY_ENGINE == "jruby"
  it_should_behave_like "map" unless RUBY_ENGINE == "jruby"

  unless RUBY_ENGINE == "jruby"
    it "keeps a live object accessible until its unique ID changes" do
      user = User.new("Kasper")
      allow(user).to receive(:__wref_unique_id__).and_return(1)
      reference = Wref.new(user, impl: :IdClassUnique)

      expect(reference.get!).to equal(user)
      expect(reference.get).to equal(user)

      allow(user).to receive(:__wref_unique_id__).and_return(2)
      expect(reference.get).to be_nil
      expect { reference.get! }.to raise_error(Wref::Recycled)
    end
  end
end
