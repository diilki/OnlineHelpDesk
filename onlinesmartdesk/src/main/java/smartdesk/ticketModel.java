package smartdesk;

public class ticketModel {
	
	private int id;
	private String name;
	private String contactno;
	private String email;
	private String description;
	private String reply;
	
	public ticketModel(int id, String name, String contactno, String email, String description,String reply) {
	    this.id = id;
	    this.name = name;
	    this.contactno = contactno;
	    this.email = email;
	    this.description = description;
	    this.reply=reply;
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
	public String getContactno() {
		return contactno;
	}
	public void setContactno(String contactno) {
		this.contactno = contactno;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getReply() {
		return reply;
	}
	public void setReply(String reply) {
		this.reply = reply;
	}
	
	
		
	
}
