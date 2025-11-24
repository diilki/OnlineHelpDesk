package smartdesk;

public class feedbackModel {
	
	private int id;
	private String name;
	private String email;
	private String contact;
	private String ratingStr;
	private String comments;
	private String reply;
	
	public feedbackModel(int id, String name, String email, String contact, String ratingStr, String comments,String reply) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.contact = contact;
		this.ratingStr = ratingStr;
		this.comments = comments;
		this.reply = reply;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getContact() {
		return contact;
	}
	public void setContact(String contact) {
		this.contact = contact;
	}
	public String getRatingStr() {
		return ratingStr;
	}
	public void setRatingStr(String ratingStr) {
		this.ratingStr = ratingStr;
	}
	public String getComments() {
		return comments;
	}
	public void setComments(String comments) {
		this.comments = comments;
	}
	public String getReply() {
		return reply;
	}
	public void setReply(String reply) {
		this.reply = reply;
	}
	
	

}
