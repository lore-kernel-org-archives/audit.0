Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142608;
	b=fT3Pq4Fv52ygScIhKwjT1aY2RrnTzU5vVnahUqog/F7xOvb8KdBzje0jFWVD80JjYbUM
	 QdGeCjuyIyWhSiRvwtf6Mrwas0/lxJDp5yfNg/re/Srugh8McF4npOJ0VJyBeai8hnlcf
	 ZT82YXzbaYA7+AOXZwca0hyn+63uF/3oXY+9JW9I589Cnj/O0sD06a2GOyi+wUEbGHxGV
	 Ml3zFGHOrvDrS7eTxcxLfBRtXdrQeYj6Y5m+XrNAYoGtv+8/jEjRxznOuNPl4V5doNLx+
	 mK763xJTWwRer76KfmayaeKC23rqToUouAZ3W7b/g2Rrf5fpZWJIUo2Er8cvk9xFbTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142608;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2uI52wB3kJzsfx9mfvsEf8GlNezwganoKx/ouPoPSUQ=;
	b=L79KzVk4rnU+zOwe/Wd87LvXxUI9kSijGcgTijfT5Fpmh25g2PIJY02jrWlEHJFgMzFv
	 pgOxToPZtV2tGU2D0zC81H2Z4iFGI+BSA3Azmv2YC/ww8UXSEKMYVC3QT1Wwop4ZLU/wI
	 mv79VJPqJ3p7MA9v0YQ8RWArB4RjEPJG+BL2B2ewLkei9L42cwQhFt+0qjrJN+VroPPp7
	 x8mUTHqlPxK2AuwJGsCAZ6LRrz0uxaaSHZ+itbWAYnIioH8PE2ILwoS3bT5LG0MqpvA92
	 qPd0N2Tbx3Y0Z8nsR8NHtnd20jcbyWQLx9kcuxxdrS0YhimkmG4bll6scHnV1WIVdqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF276606A31D;
	Sun, 13 Dec 2026 06:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF276606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: bff49a14f6bc11f19a56ed5b684f684d-20261213
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_T1, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:653438e8-2277-49a1-847a-9900970663c9,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:653438e8-2277-49a1-847a-9900970663c9,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:592263b3340a1771e9d39f1911f7c2a3,BulkI
	D:261213141639EG4W0J3P,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99|300|350,EDM:-3,IP:-2,URL:99|1,File:nil,RT:
	nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:
	0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: bff49a14f6bc11f19a56ed5b684f684d-20261213
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 13486; Sun, 13 Dec 2026 14:16:35 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Paul Moore <paul@paul-moore.com>,
	Eric Paris <eparis@redhat.com>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	Ricardo Robaina <rrobaina@redhat.com>,
	audit@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] audit: reuse exe mark in audit_dupe_rule()
Date: Sun, 13 Dec 2026 01:16:33 -0500
Message-ID: <20261213061633.2542449-1-maguicai@kylinos.cn>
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
audit_dupe_exe()") passed the watch event's dir and child through
struct audit_watch_ctx into audit_alloc_mark() to avoid calling
kern_path_parent() during audit_update_watch().

When a rule combines AUDIT_WATCH and AUDIT_EXE for different paths, such
as -F path=/etc/shadow -F exe=/usr/bin/passwd, ctx->dir and ctx->child
belong to the watched file rather than the executable.  When the watched
file is created, deleted, or renamed, audit_dupe_rule() attaches the
duplicated exe mark to the watch's parent directory and overwrites dev
and ino with the watched file's values, or AUDIT_INO_UNSET on deletion.
audit_exe_compare() then stops matching the executable and executable
updates are no longer tracked.

Since audit_dupe_rule() is only called under audit_filter_mutex by
audit_update_watch() and update_lsm_rule() to replace an existing rule,
carry old->exe over to the new rule on success just like watch and tree,
and remove it only on duplication failure.  Drop audit_dupe_exe() and
struct audit_watch_ctx, and serialize audit_mark->rule accesses under
audit_filter_mutex so audit_autoremove_mark_rule() cannot race with
rule replacement or removal.

Fixes: 81905b5acbe7 ("audit: fix recursive locking deadlock in audit_dupe_exe()")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
v2:
- Carry old->exe over to the new rule instead of recreating a mark from
  old_mark->mark.connector, avoiding the unmount and dev/ino update
  races pointed out in v1 review.
- Protect audit_mark->rule with audit_filter_mutex in the add,
  duplication, removal, and autoremove paths.
- v1: https://lore.kernel.org/r/20261207162237.1535137-1-maguicai@kylinos.cn

 kernel/audit.h          | 28 +++++++++----------
 kernel/audit_fsnotify.c | 58 +++++++++++++++++++++-----------------
 kernel/audit_tree.c     |  2 +-
 kernel/audit_watch.c    | 48 ++++++++-----------------------
 kernel/auditfilter.c    | 62 ++++++++++++++++++++++++-----------------
 5 files changed, 94 insertions(+), 104 deletions(-)

diff --git a/kernel/audit.h b/kernel/audit.h
index 7640d2c0fba45..682a446cbab03 100644
--- a/kernel/audit.h
+++ b/kernel/audit.h
@@ -256,16 +256,11 @@ int audit_send_list_thread(void *_dest);
 
 extern struct mutex audit_filter_mutex;
 extern int audit_del_rule(struct audit_entry *entry);
+int audit_del_rule_locked(struct audit_entry *entry);
 extern void audit_free_rule_rcu(struct rcu_head *head);
 extern struct list_head audit_filter_list[];
 
-struct audit_watch_ctx {
-	struct inode *dir;
-	struct inode *child;
-};
-
-extern struct audit_entry *audit_dupe_rule(struct audit_krule *old,
-					   struct audit_watch_ctx *ctx);
+struct audit_entry *audit_dupe_rule(struct audit_krule *old);
 extern void audit_log_d_path_exe(struct audit_buffer *ab,
 				 struct mm_struct *mm);
 
@@ -290,16 +285,14 @@ extern void audit_remove_watch_rule(struct audit_krule *krule);
 extern char *audit_watch_path(struct audit_watch *watch);
 extern int audit_watch_compare(struct audit_watch *watch, u64 ino, dev_t dev);
 
-extern struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule,
-						    char *pathname, int len,
-						    struct audit_watch_ctx *ctx);
+struct audit_fsnotify_mark *audit_alloc_mark(char *pathname, int len);
 extern char *audit_mark_path(struct audit_fsnotify_mark *mark);
 extern void audit_remove_mark(struct audit_fsnotify_mark *audit_mark);
 extern void audit_remove_mark_rule(struct audit_krule *krule);
+void audit_set_mark_rule(struct audit_fsnotify_mark *audit_mark,
+			 struct audit_krule *krule);
 extern int audit_mark_compare(struct audit_fsnotify_mark *mark, u64 ino,
 			      dev_t dev);
-extern int audit_dupe_exe(struct audit_krule *new, struct audit_krule *old,
-			  struct audit_watch_ctx *ctx);
 extern int audit_exe_compare(struct task_struct *tsk,
 			     struct audit_fsnotify_mark *mark);
 
@@ -332,13 +325,20 @@ extern struct list_head *audit_killed_trees(void);
 #define audit_watch_path(w) ""
 #define audit_watch_compare(w, i, d) 0
 
-#define audit_alloc_mark(k, p, l, c) (ERR_PTR(-EINVAL))
+static inline struct audit_fsnotify_mark *
+audit_alloc_mark(char *pathname, int len)
+{
+	return ERR_PTR(-EINVAL);
+}
 #define audit_mark_path(m) ""
 #define audit_remove_mark(m) do { } while (0)
 #define audit_remove_mark_rule(k) do { } while (0)
+static inline void audit_set_mark_rule(struct audit_fsnotify_mark *audit_mark,
+				       struct audit_krule *krule)
+{
+}
 #define audit_mark_compare(m, i, d) 0
 #define audit_exe_compare(t, m) (-EINVAL)
-#define audit_dupe_exe(n, o, c) (-EINVAL)
 
 #define audit_remove_tree_rule(rule) BUG()
 #define audit_add_tree_rule(rule) -EINVAL
diff --git a/kernel/audit_fsnotify.c b/kernel/audit_fsnotify.c
index fa33d57e43207..1b97d0f304a8f 100644
--- a/kernel/audit_fsnotify.c
+++ b/kernel/audit_fsnotify.c
@@ -71,30 +71,21 @@ static void audit_update_mark(struct audit_fsnotify_mark *audit_mark,
 	audit_mark->ino = inode ? inode->i_ino : AUDIT_INO_UNSET;
 }
 
-struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule, char *pathname,
-					     int len, struct audit_watch_ctx *ctx)
+struct audit_fsnotify_mark *audit_alloc_mark(char *pathname, int len)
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
@@ -105,10 +96,9 @@ struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule, char *pa
 	fsnotify_init_mark(&audit_mark->mark, audit_fsnotify_group);
 	audit_mark->mark.mask = AUDIT_FS_EVENTS;
 	audit_mark->path = pathname;
-	audit_mark->rule = krule;
 
-	audit_update_mark(audit_mark, child);
-	ret = fsnotify_add_inode_mark(&audit_mark->mark, dir, allow_dups);
+	audit_update_mark(audit_mark, d_inode(dentry));
+	ret = fsnotify_add_inode_mark(&audit_mark->mark, inode, 0);
 
 	if (ret < 0) {
 		audit_mark->path = NULL;
@@ -116,10 +106,8 @@ struct audit_fsnotify_mark *audit_alloc_mark(struct audit_krule *krule, char *pa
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
 
@@ -147,20 +135,38 @@ void audit_remove_mark(struct audit_fsnotify_mark *audit_mark)
 	fsnotify_put_mark(&audit_mark->mark);
 }
 
+void audit_set_mark_rule(struct audit_fsnotify_mark *audit_mark,
+			 struct audit_krule *krule)
+{
+	lockdep_assert_held(&audit_filter_mutex);
+	audit_mark->rule = krule;
+}
+
 void audit_remove_mark_rule(struct audit_krule *krule)
 {
 	struct audit_fsnotify_mark *mark = krule->exe;
 
+	lockdep_assert_held(&audit_filter_mutex);
+	mark->rule = NULL;
 	audit_remove_mark(mark);
 }
 
 static void audit_autoremove_mark_rule(struct audit_fsnotify_mark *audit_mark)
 {
-	struct audit_krule *rule = audit_mark->rule;
-	struct audit_entry *entry = container_of(rule, struct audit_entry, rule);
+	struct audit_krule *rule;
+	struct audit_entry *entry;
+
+	mutex_lock(&audit_filter_mutex);
+	rule = audit_mark->rule;
+	if (!rule) {
+		mutex_unlock(&audit_filter_mutex);
+		return;
+	}
+	entry = container_of(rule, struct audit_entry, rule);
 
 	audit_mark_log_rule_change(audit_mark, "autoremove_rule");
-	audit_del_rule(entry);
+	audit_del_rule_locked(entry);
+	mutex_unlock(&audit_filter_mutex);
 }
 
 /* Update mark data in audit rules based on fsnotify events. */
diff --git a/kernel/audit_tree.c b/kernel/audit_tree.c
index e83b9fef048ff..4d12a6f22b974 100644
--- a/kernel/audit_tree.c
+++ b/kernel/audit_tree.c
@@ -575,7 +575,7 @@ static void kill_rules(struct audit_context *context, struct audit_tree *tree)
 
 		list_del_init(&rule->rlist);
 		if (entry->rule.exe)
-			audit_remove_mark(entry->rule.exe);
+			audit_remove_mark_rule(&entry->rule);
 		call_rcu(&entry->rcu, audit_free_rule_rcu);
 	}
 }
diff --git a/kernel/audit_watch.c b/kernel/audit_watch.c
index 28fab822ca0c6..c3aa176daa911 100644
--- a/kernel/audit_watch.c
+++ b/kernel/audit_watch.c
@@ -244,8 +244,7 @@ static void audit_watch_log_rule_change(struct audit_krule *r, struct audit_watc
 /* Update inode info in audit rules based on filesystem event. */
 static void audit_update_watch(struct audit_parent *parent,
 			       const struct qstr *dname, dev_t dev,
-			       u64 ino, unsigned int invalidating,
-			       struct audit_watch_ctx *ctx)
+			       u64 ino, unsigned int invalidating)
 {
 	struct audit_watch *owatch, *nwatch, *nextw;
 	struct audit_krule *r, *nextr;
@@ -281,11 +280,13 @@ static void audit_update_watch(struct audit_parent *parent,
 			list_del(&oentry->rule.rlist);
 			list_del_rcu(&oentry->list);
 
-			nentry = audit_dupe_rule(&oentry->rule, ctx);
+			nentry = audit_dupe_rule(&oentry->rule);
 			if (IS_ERR(nentry)) {
 				list_del(&oentry->rule.list);
 				audit_rule_unaccount(r);
 				audit_panic("error updating watch, removing");
+				if (oentry->rule.exe)
+					audit_remove_mark_rule(&oentry->rule);
 			} else {
 				int h = audit_hash_ino(ino);
 
@@ -302,8 +303,6 @@ static void audit_update_watch(struct audit_parent *parent,
 				list_replace(&oentry->rule.list,
 					     &nentry->rule.list);
 			}
-			if (oentry->rule.exe)
-				audit_remove_mark(oentry->rule.exe);
 
 			call_rcu(&oentry->rcu, audit_free_rule_rcu);
 		}
@@ -333,7 +332,7 @@ static void audit_remove_parent_watches(struct audit_parent *parent)
 			e = container_of(r, struct audit_entry, rule);
 			audit_watch_log_rule_change(r, w, "remove_rule");
 			if (e->rule.exe)
-				audit_remove_mark(e->rule.exe);
+				audit_remove_mark_rule(&e->rule);
 			list_del(&r->rlist);
 			list_del(&r->list);
 			list_del_rcu(&e->list);
@@ -482,17 +481,12 @@ static int audit_watch_handle_event(struct fsnotify_mark *inode_mark, u32 mask,
 	if (WARN_ON_ONCE(inode_mark->group != audit_watch_group))
 		return 0;
 
-	if (mask & (FS_CREATE|FS_MOVED_TO) && inode) {
-		struct audit_watch_ctx ctx = { .dir = dir, .child = inode };
-
-		audit_update_watch(parent, dname, inode->i_sb->s_dev, inode->i_ino, 0,
-				   &ctx);
-	} else if (mask & (FS_DELETE|FS_MOVED_FROM)) {
-		struct audit_watch_ctx ctx = { .dir = dir, .child = NULL };
-
-		audit_update_watch(parent, dname, AUDIT_DEV_UNSET, AUDIT_INO_UNSET, 1,
-				   &ctx);
-	}
+	if (mask & (FS_CREATE | FS_MOVED_TO) && inode)
+		audit_update_watch(parent, dname, inode->i_sb->s_dev,
+				   inode->i_ino, 0);
+	else if (mask & (FS_DELETE | FS_MOVED_FROM))
+		audit_update_watch(parent, dname, AUDIT_DEV_UNSET,
+				   AUDIT_INO_UNSET, 1);
 	else if (mask & (FS_DELETE_SELF|FS_UNMOUNT|FS_MOVE_SELF))
 		audit_remove_parent_watches(parent);
 
@@ -515,26 +509,6 @@ static int __init audit_watch_init(void)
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
index cf91ba6f3617b..5feabce60dc66 100644
--- a/kernel/auditfilter.c
+++ b/kernel/auditfilter.c
@@ -621,7 +621,7 @@ static struct audit_entry *audit_data_to_entry(struct audit_rule_data *data,
 				err = PTR_ERR(str);
 				goto exit_free;
 			}
-			audit_mark = audit_alloc_mark(&entry->rule, str, f_val, NULL);
+			audit_mark = audit_alloc_mark(str, f_val);
 			if (IS_ERR(audit_mark)) {
 				kfree(str);
 				err = PTR_ERR(audit_mark);
@@ -842,14 +842,16 @@ static inline int audit_dupe_lsm_field(struct audit_field *df,
 	return ret;
 }
 
-/* Duplicate an audit rule.  This will be a deep copy with the exception
- * of the watch - that pointer is carried over.  The LSM specific fields
- * will be updated in the copy.  The point is to be able to replace the old
- * rule with the new rule in the filterlist, then free the old rule.
- * The rlist element is undefined; list manipulations are handled apart from
- * the initial copy. */
-struct audit_entry *audit_dupe_rule(struct audit_krule *old,
-				    struct audit_watch_ctx *ctx)
+/*
+ * Duplicate an audit rule.  This will be a deep copy with the exception
+ * of the watch and exe mark - those pointers are carried over.  The LSM
+ * specific fields will be updated in the copy.  The point is to be able
+ * to replace the old rule with the new rule in the filterlist, then free
+ * the old rule.  The rlist element is undefined; list manipulations are
+ * handled apart from the initial copy.  Caller must hold
+ * audit_filter_mutex.
+ */
+struct audit_entry *audit_dupe_rule(struct audit_krule *old)
 {
 	u32 fcount = old->field_count;
 	struct audit_entry *entry;
@@ -907,13 +909,8 @@ struct audit_entry *audit_dupe_rule(struct audit_krule *old,
 			else
 				new->filterkey = fk;
 			break;
-		case AUDIT_EXE:
-			err = audit_dupe_exe(new, old, ctx);
-			break;
 		}
 		if (err) {
-			if (new->exe)
-				audit_remove_mark(new->exe);
 			audit_free_rule(entry);
 			return ERR_PTR(err);
 		}
@@ -924,6 +921,11 @@ struct audit_entry *audit_dupe_rule(struct audit_krule *old,
 		new->watch = old->watch;
 	}
 
+	if (old->exe) {
+		new->exe = old->exe;
+		audit_set_mark_rule(new->exe, new);
+	}
+
 	return entry;
 }
 
@@ -1028,25 +1030,24 @@ static inline int audit_add_rule(struct audit_entry *entry)
 			      &audit_rules_list[entry->rule.listnr]);
 		list_add_tail_rcu(&entry->list, list);
 	}
+	if (entry->rule.exe)
+		audit_set_mark_rule(entry->rule.exe, &entry->rule);
 	audit_rule_account(&entry->rule);
 	mutex_unlock(&audit_filter_mutex);
 
 	return err;
 }
 
-/* Remove an existing rule from filterlist. */
-int audit_del_rule(struct audit_entry *entry)
+/* Remove an existing rule from filterlist; caller must hold audit_filter_mutex. */
+int audit_del_rule_locked(struct audit_entry *entry)
 {
 	struct audit_entry  *e;
 	struct list_head *list;
-	int ret = 0;
 
-	mutex_lock(&audit_filter_mutex);
+	lockdep_assert_held(&audit_filter_mutex);
 	e = audit_find_rule(entry, &list);
-	if (!e) {
-		ret = -ENOENT;
-		goto out;
-	}
+	if (!e)
+		return -ENOENT;
 
 	list_del_rcu(&e->list);
 	list_del(&e->rule.list);
@@ -1064,7 +1065,16 @@ int audit_del_rule(struct audit_entry *entry)
 	audit_rule_unaccount(&e->rule);
 	call_rcu(&e->rcu, audit_free_rule_rcu);
 
-out:
+	return 0;
+}
+
+/* Remove an existing rule from filterlist. */
+int audit_del_rule(struct audit_entry *entry)
+{
+	int ret;
+
+	mutex_lock(&audit_filter_mutex);
+	ret = audit_del_rule_locked(entry);
 	mutex_unlock(&audit_filter_mutex);
 
 	return ret;
@@ -1412,9 +1422,7 @@ static int update_lsm_rule(struct audit_krule *r)
 	if (!security_audit_rule_known(r))
 		return 0;
 
-	nentry = audit_dupe_rule(r, NULL);
-	if (entry->rule.exe)
-		audit_remove_mark(entry->rule.exe);
+	nentry = audit_dupe_rule(r);
 	if (IS_ERR(nentry)) {
 		/* save the first error encountered for the
 		 * return value */
@@ -1424,6 +1432,8 @@ static int update_lsm_rule(struct audit_krule *r)
 			list_del(&r->rlist);
 		list_del_rcu(&entry->list);
 		list_del(&r->list);
+		if (entry->rule.exe)
+			audit_remove_mark_rule(&entry->rule);
 		audit_rule_unaccount(r);
 	} else {
 		if (r->watch || r->tree)
-- 
2.47.3

