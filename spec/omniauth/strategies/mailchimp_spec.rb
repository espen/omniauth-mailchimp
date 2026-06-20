require 'spec_helper'
require 'omniauth-mailchimp'

describe OmniAuth::Strategies::Mailchimp do
  before :each do
    @request = double('Request')
  end

  subject do
    OmniAuth::Strategies::Mailchimp.new(nil, @options || {}).tap do |strategy|
      allow(strategy).to receive(:request) { @request }
      allow(strategy).to receive(:script_name) { "" }
    end
  end

  it_should_behave_like 'an oauth2 strategy'

  describe '#client' do
    it 'has correct Mailchimp api site' do
      expect(subject.options.client_options.site).to eq('https://login.mailchimp.com')
    end

    it 'has correct access token path' do
      expect(subject.options.client_options.token_url).to eq('/oauth2/token')
    end

    it 'has correct authorize url' do
      expect(subject.options.client_options.authorize_url).to eq('/oauth2/authorize')
    end
  end

  describe '#callback_path' do
    it 'should have the correct callback path' do
      expect(subject.callback_path).to eq('/auth/mailchimp/callback')
    end
  end
end
