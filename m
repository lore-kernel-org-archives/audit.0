Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660575;
	b=LKi+g3uNFkb27+f5lJiF4UoFSYLV91BRvsM8n1S35NGP2I3u/0OYUP7Z/fZCGoNmwSFQ
	 /49wPLOMapj9bUULvkabe6gxWR2NVDZg6VRrCA0k98sr+KDFkjaAo+BdDNFgqXbV/u9y4
	 nsQnDzwywVV78ZCE4lpUPiED0fNZyrNSIGrdEoHkVLZOraKDFElURbzhivtVuxyaaR2bD
	 lIylYFfhGvO+Q8MG/HfNq7V+g1fydoAJEmn/zQwxoyMroJJCqzBvcI8xVZGCq0rBmuSkA
	 NaUpNVnd9tKWEyHuEsiJ4P679t8EIzT5+rBkvy7KJYEhNfDvnF3fQQFduNGBcEQLqNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660575;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d58yZEjZGd/f80INEw4wVi1e2yiVNLFlZpwOdTIg6V8=;
	b=Cy9iy5dW73Sxvrlbi7Jf+4p2+7k/Tet1uExCqLbRF1KvTeqfAtusJ1m8Nz+Pr6HYmHqe
	 oGM69uhLneLdbqpVyXukS3apg+qZig9fE6ypyA1ympzNUtBY5rQEtaxDaZ/UeMpz8ShfY
	 nLn336A3YsFF+6mnioKQzbcWGCPquOP+2gjCzD+xfncFXW6Nbyba4N87z1v4cv2HSii2i
	 17pd4T2kYgXaYlx3TDufORvG9eATMb0kq3esNnwYVeJh7dfGBRX/PmEAWLdJAPsnGCbj3
	 2ywfxZqRBzA8mjNb62U8FcUwVIoYhQSmC3XOsxBu5MPNu7tQCXbKtQnCry0yyJDJhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA208606A32F;
	Mon,  7 Dec 2026 16:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA208606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6c362890f25a11f19a56ed5b684f684d-20261208
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, CIE_UNKNOWN, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c0e81964-43f8-4a03-b16d-c02144acfef7,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:c0e81964-43f8-4a03-b16d-c02144acfef7,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:ba3b4827f5b54235aa3a19676d3c1616,BulkI
	D:2612080022439XXTRIEX,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99|300|350,EDM:-3,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6c362890f25a11f19a56ed5b684f684d-20261208
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1969360009; Tue, 08 Dec 2026 00:22:40 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Paul Moore <paul@paul-moore.com>,
	Eric Paris <eparis@redhat.com>
Cc: Ricardo Robaina <rrobaina@redhat.com>,
	audit@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH] audit: preserve exe mark directory and inode in audit_dupe_exe()
Date: Tue,  8 Dec 2026 00:22:37 +0800
Message-ID: <20261207162237.1535137-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 81905b5acbe7 ("audit: fix recursive locking deadlock in
audit_dupe_exe()") passed the watch event's {dir, child} through
struct audit_watch_ctx into audit_alloc_mark() to avoid calling
kern_path_parent() during audit_update_watch().

When a rule combines AUDIT_WATCH and AUDIT_EXE with different paths
(for example -F path=/etc/shadow -F exe=/usr/bin/passwd), ctx->dir
and ctx->child belong to the watched file, not to the executable.
On a create, delete or rename of the watched file, the rule is
duplicated and audit_alloc_mark() attaches the duplicated AUDIT_EXE
mark to the watch's parent directory, overwriting audit_mark->dev and
audit_mark->ino with the watched file's inode (AUDIT_INO_UNSET on
delete).  The rule stays listed, but audit_exe_compare() stops
matching the executable and updates to the executable are no longer
tracked.

Move audit_dupe_exe() to audit_fsnotify.c, next to
audit_fsnotify_group and audit_update_mark(), and duplicate the
existing mark directly.  The parent directory inode is read from
old->exe->mark.connector under conn->lock, so no path lookup is
needed.  old->exe->dev and old->exe->ino are kept unless the event
happened in the executable's parent directory and its dname matches
the executable name.  audit_alloc_mark() goes back to its
three-argument form.

Fixes: 81905b5acbe7 ("audit: fix recursive locking deadlock in audit_dupe_exe()")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
 kernel/audit.h          | 10 +++--
 kernel/audit_fsnotify.c | 93 +++++++++++++++++++++++++++++++----------
 kernel/audit_watch.c    | 32 +++++---------
 kernel/auditfilter.c    |  2 +-
 4 files changed, 89 insertions(+), 48 deletions(-)

diff --git a/kernel/audit.h b/kernel/audit.h
index 7640d2c0fba45..7c0c27a233b8f 100644
--- a/kernel/audit.h
+++ b/kernel/audit.h
@@ -262,6 +262,7 @@ extern struct list_head audit_filter_list[];
 struct audit_watch_ctx {
 	struct inode *dir;
 	struct inode *child;
+	const struct qstr *dname;
 };
 
 extern struct audit_entry *audit_dupe_rule(struct audit_krule *old,
@@ -291,8 +292,7 @@ extern char *audit_watch_path(struct audit_watch *watch);
 extern int audit_watch_compare(struct audit_watch *watch, u64 ino, dev_t dev);
 
 extern struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule,
-						    char *pathname, int len,
-						    struct audit_watch_ctx *ctx);
+						    char *pathname, int len);
 extern char *audit_mark_path(struct audit_fsnotify_mark *mark);
 extern void audit_remove_mark(struct audit_fsnotify_mark *audit_mark);
 extern void audit_remove_mark_rule(struct audit_krule *krule);
@@ -332,7 +332,11 @@ extern struct list_head *audit_killed_trees(void);
 #define audit_watch_path(w) ""
 #define audit_watch_compare(w, i, d) 0
 
-#define audit_alloc_mark(k, p, l, c) (ERR_PTR(-EINVAL))
+static inline struct audit_fsnotify_mark *
+audit_alloc_mark(struct audit_krule *krule, char *pathname, int len)
+{
+	return ERR_PTR(-EINVAL);
+}
 #define audit_mark_path(m) ""
 #define audit_remove_mark(m) do { } while (0)
 #define audit_remove_mark_rule(k) do { } while (0)
diff --git a/kernel/audit_fsnotify.c b/kernel/audit_fsnotify.c
index fa33d57e43207..0a95017c42e9a 100644
--- a/kernel/audit_fsnotify.c
+++ b/kernel/audit_fsnotify.c
@@ -71,30 +71,22 @@ static void audit_update_mark(struct audit_fsnotify_mark *audit_mark,
 	audit_mark->ino = inode ? inode->i_ino : AUDIT_INO_UNSET;
 }
 
-struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule, char *pathname,
-					     int len, struct audit_watch_ctx *ctx)
+struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule,
+					     char *pathname, int len)
 {
 	struct audit_fsnotify_mark *audit_mark;
 	struct path path;
 	struct dentry *dentry;
-	struct inode *dir, *child;
-	int ret, allow_dups;
+	struct inode *inode;
+	int ret;
 
 	if (pathname[0] != '/' || pathname[len-1] == '/')
 		return ERR_PTR(-EINVAL);
 
-	if (!ctx) {
-		dentry = kern_path_parent(pathname, &path);
-		if (IS_ERR(dentry))
-			return ERR_CAST(dentry); /* returning an error */
-		dir = d_inode(path.dentry);
-		child = d_inode(dentry);
-		allow_dups = 0;
-	} else {
-		dir = ctx->dir;
-		child = ctx->child;
-		allow_dups = 1;
-	}
+	dentry = kern_path_parent(pathname, &path);
+	if (IS_ERR(dentry))
+		return ERR_CAST(dentry); /* returning an error */
+	inode = d_inode(path.dentry);
 
 	audit_mark = kzalloc_obj(*audit_mark);
 	if (unlikely(!audit_mark)) {
@@ -107,8 +99,8 @@ struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule, char *pa
 	audit_mark->path = pathname;
 	audit_mark->rule = krule;
 
-	audit_update_mark(audit_mark, child);
-	ret = fsnotify_add_inode_mark(&audit_mark->mark, dir, allow_dups);
+	audit_update_mark(audit_mark, d_inode(dentry));
+	ret = fsnotify_add_inode_mark(&audit_mark->mark, inode, 0);
 
 	if (ret < 0) {
 		audit_mark->path = NULL;
@@ -116,13 +108,70 @@ struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule, char *pa
 		audit_mark = ERR_PTR(ret);
 	}
 out:
-	if (!ctx) {
-		dput(dentry);
-		path_put(&path);
-	}
+	dput(dentry);
+	path_put(&path);
 	return audit_mark;
 }
 
+int audit_dupe_exe(struct audit_krule *new, struct audit_krule *old,
+		   struct audit_watch_ctx *ctx)
+{
+	struct audit_fsnotify_mark *old_mark = old->exe;
+	struct audit_fsnotify_mark *audit_mark;
+	struct fsnotify_mark_connector *conn;
+	struct inode *dir = NULL;
+	char *pathname;
+	int ret;
+
+	pathname = kstrdup(old_mark->path, GFP_KERNEL);
+	if (!pathname)
+		return -ENOMEM;
+
+	conn = READ_ONCE(old_mark->mark.connector);
+	if (conn) {
+		spin_lock(&conn->lock);
+		if (conn->type == FSNOTIFY_OBJ_TYPE_INODE && conn->obj)
+			dir = igrab(conn->obj);
+		spin_unlock(&conn->lock);
+	}
+	if (!dir) {
+		kfree(pathname);
+		return -ENOENT;
+	}
+
+	audit_mark = kzalloc_obj(*audit_mark);
+	if (unlikely(!audit_mark)) {
+		iput(dir);
+		kfree(pathname);
+		return -ENOMEM;
+	}
+
+	fsnotify_init_mark(&audit_mark->mark, audit_fsnotify_group);
+	audit_mark->mark.mask = AUDIT_FS_EVENTS;
+	audit_mark->path = pathname;
+	audit_mark->rule = new;
+
+	if (ctx && dir == ctx->dir &&
+	    !audit_compare_dname_path(ctx->dname, pathname, AUDIT_NAME_FULL)) {
+		audit_update_mark(audit_mark, ctx->child);
+	} else {
+		audit_mark->dev = READ_ONCE(old_mark->dev);
+		audit_mark->ino = READ_ONCE(old_mark->ino);
+	}
+
+	ret = fsnotify_add_inode_mark(&audit_mark->mark, dir, 0);
+	iput(dir);
+	if (ret < 0) {
+		audit_mark->path = NULL;
+		fsnotify_put_mark(&audit_mark->mark);
+		kfree(pathname);
+		return ret;
+	}
+
+	new->exe = audit_mark;
+	return 0;
+}
+
 static void audit_mark_log_rule_change(struct audit_fsnotify_mark *audit_mark, char *op)
 {
 	struct audit_buffer *ab;
diff --git a/kernel/audit_watch.c b/kernel/audit_watch.c
index 28fab822ca0c6..15c25f62e5315 100644
--- a/kernel/audit_watch.c
+++ b/kernel/audit_watch.c
@@ -483,12 +483,20 @@ static int audit_watch_handle_event(struct fsnotify_mark *inode_mark, u32 mask,
 		return 0;
 
 	if (mask & (FS_CREATE|FS_MOVED_TO) && inode) {
-		struct audit_watch_ctx ctx = { .dir = dir, .child = inode };
+		struct audit_watch_ctx ctx = {
+			.dir = dir,
+			.child = inode,
+			.dname = dname,
+		};
 
 		audit_update_watch(parent, dname, inode->i_sb->s_dev, inode->i_ino, 0,
 				   &ctx);
 	} else if (mask & (FS_DELETE|FS_MOVED_FROM)) {
-		struct audit_watch_ctx ctx = { .dir = dir, .child = NULL };
+		struct audit_watch_ctx ctx = {
+			.dir = dir,
+			.child = NULL,
+			.dname = dname,
+		};
 
 		audit_update_watch(parent, dname, AUDIT_DEV_UNSET, AUDIT_INO_UNSET, 1,
 				   &ctx);
@@ -515,26 +523,6 @@ static int __init audit_watch_init(void)
 }
 device_initcall(audit_watch_init);
 
-int audit_dupe_exe(struct audit_krule *new, struct audit_krule *old,
-		   struct audit_watch_ctx *ctx)
-{
-	struct audit_fsnotify_mark *audit_mark;
-	char *pathname;
-
-	pathname = kstrdup(audit_mark_path(old->exe), GFP_KERNEL);
-	if (!pathname)
-		return -ENOMEM;
-
-	audit_mark = audit_alloc_mark(new, pathname, strlen(pathname), ctx);
-	if (IS_ERR(audit_mark)) {
-		kfree(pathname);
-		return PTR_ERR(audit_mark);
-	}
-	new->exe = audit_mark;
-
-	return 0;
-}
-
 int audit_exe_compare(struct task_struct *tsk, struct audit_fsnotify_mark *mark)
 {
 	struct file *exe_file;
diff --git a/kernel/auditfilter.c b/kernel/auditfilter.c
index cf91ba6f3617b..50311326aac89 100644
--- a/kernel/auditfilter.c
+++ b/kernel/auditfilter.c
@@ -621,7 +621,7 @@ static struct audit_entry *audit_data_to_entry(struct audit_rule_data *data,
 				err = PTR_ERR(str);
 				goto exit_free;
 			}
-			audit_mark = audit_alloc_mark(&entry->rule, str, f_val, NULL);
+			audit_mark = audit_alloc_mark(&entry->rule, str, f_val);
 			if (IS_ERR(audit_mark)) {
 				kfree(str);
 				err = PTR_ERR(audit_mark);
-- 
2.47.3

