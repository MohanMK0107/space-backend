class CreateEmailVerifications < ActiveRecord::Migration[8.1]
  def change
    create_table :email_verifications do |t|
      t.bigint :user_id, null: false
      t.boolean :verified, default: false
      t.string :otp_digest, null: false
      t.datetime :expires_at, null: false
      t.datetime :verified_at
      t.integer :attempts, default: 0
      t.datetime :last_sent_at
      t.timestamps
    end
  end
end
