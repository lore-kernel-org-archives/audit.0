Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640643;
	b=vIKTVmR7l4Vw35Ncti3l+g2Lf+421WYbNFy97xK5W+UHWPqFDXnCYjfW0iXQ87ouxoGr
	 nJtGCu+TEyAh7ZlcksHCIWGNdcFzvCClPXRD1K9UJD9wKQBEH7VJWZLcczcbzZ1hjZOvJ
	 1Kv0c/Auh7ugrcS1jLB21qDWOqJr/1Ro41YjA4QJsddwpy+lndlq+euih7BlHWUfQQnQ0
	 o1CYIma7Gx5XtObwF7QOl+q9zqnTSksjefRin/6e+cVjUlIvW1GsE0sJ4GbE+mYHgV4c6
	 TLTF08cT2XUev4eHSjUdV2EXksq+uZG3hZVaQ9rKj4la0TepGWdfDzZSha43envH9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640643;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K19Z+Sa5eYACBNarY3Z8J9TZPWGlOmYiXqYsEf6meeE=;
	b=DGJL4CwP/6A0puPrhHW2VnjqiFSLhcY03iHcQ36tydFQ2KYJxULC/qM900Mm7yZBTbxd
	 xILtOh0hVPtK//la09avtjvpHoPVw6BzUopZV5dDlEMu9uy0MtiBvdFyafGFpVA7vKMDt
	 VcF8sihzHLIC7/zZpD7q9OVwp02Lk1i0I8GHh1LMvXt1YN1jOQp7YZNntudPmr/nYCbJC
	 oqTaOB2gTHYj0O9fKIhG+KcfzEvi3it3V4P7J+kfSa8cl5sEbBGCGraLJrz2pDfVY3ucJ
	 c09jJ5IBgegVm2WcIhFb3wJmhwmq06ohKoMEwmF0RIJzUR1lQEvCpOP0v2+24lbp1Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37EF606A338;
	Mon,  7 Dec 2026 10:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37EF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 02f21840f22c11f19a56ed5b684f684d-20261207
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b2eb3d12-82cf-4480-bf3e-0c4a7f5abef1,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:b2eb3d12-82cf-4480-bf3e-0c4a7f5abef1,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:e523de024e995c5a4afd18be49cc6302,BulkI
	D:26120718502961444CM3,BulkQuantity:0,SF:17|19|38|66|78|102|127|136|153|85
	0|865|898,TC:nil,Content:0|15|50|99,EDM:5|-100,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 02f21840f22c11f19a56ed5b684f684d-20261207
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1860775273; Mon, 07 Dec 2026 18:50:26 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Paul Moore <paul@paul-moore.com>,
	Eric Paris <eparis@redhat.com>
Cc: audit@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] audit: fix exe mark UAF in watch and LSM rule updates
Date: Mon,  7 Dec 2026 18:50:24 +0800
Message-ID: <20261207105024.1381315-1-maguicai@kylinos.cn>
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

audit_update_watch(), audit_remove_parent_watches() and
update_lsm_rule() call audit_remove_mark() on rule.exe without waiting
for an RCU grace period. The last two also drop the mark before the
entry is unlinked from audit_inode_hash or audit_filter_list.

audit_remove_mark() queues the fsnotify mark for the reaper workqueue,
which waits only for fsnotify_mark_srcu before freeing it.
audit_filter_rules() is called under rcu_read_lock(), not
fsnotify_mark_srcu, so it can still reach audit_exe_compare() ->
audit_mark_compare() after the mark is freed:

  BUG: KASAN: slab-use-after-free in audit_mark_compare+0x98/0xc0
  Read of size 8 at addr ffff0000cba64708 by task audit_exe_uaf_r/103
  Call trace:
   audit_mark_compare+0x98/0xc0
   audit_exe_compare+0x110/0x180
   audit_filter_rules+0xd30/0x3e2c
   __audit_filter_op+0x108/0x2b4
   audit_filter_inodes.part.0+0xf8/0x240
   __audit_syscall_exit+0x120/0x248
  Freed by task 13:
   kfree+0x1e8/0x5d4
   audit_fsnotify_free_mark+0x3c/0x60
   fsnotify_final_mark_destroy+0x74/0xc0
   fsnotify_mark_destroy_workfn+0x1b4/0x2a0

Move the rules that still carry rule.exe to a local list and call
audit_remove_mark() and audit_free_rule_rcu() only after a single
synchronize_rcu(), as audit_del_rule() and kill_rules() do.

Fixes: 34d99af52ad4 ("audit: implement audit by executable")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
 kernel/audit_watch.c | 35 +++++++++++++++++++++++++++++------
 kernel/auditfilter.c | 24 +++++++++++++++++++-----
 2 files changed, 48 insertions(+), 11 deletions(-)

diff --git a/kernel/audit_watch.c b/kernel/audit_watch.c
index 28fab822ca0c6..028c8628f905f 100644
--- a/kernel/audit_watch.c
+++ b/kernel/audit_watch.c
@@ -241,6 +241,24 @@ static void audit_watch_log_rule_change(struct audit_krule *r, struct audit_watc
 	audit_log_end(ab);
 }
 
+/* Drop the exe marks and free the rules after an RCU grace period. */
+static void audit_free_exe_rules(struct list_head *exe_rules)
+{
+	struct audit_krule *r, *nextr;
+	struct audit_entry *e;
+
+	if (list_empty(exe_rules))
+		return;
+
+	synchronize_rcu();
+	list_for_each_entry_safe(r, nextr, exe_rules, rlist) {
+		e = container_of(r, struct audit_entry, rule);
+		list_del_init(&r->rlist);
+		audit_remove_mark(e->rule.exe);
+		call_rcu(&e->rcu, audit_free_rule_rcu);
+	}
+}
+
 /* Update inode info in audit rules based on filesystem event. */
 static void audit_update_watch(struct audit_parent *parent,
 			       const struct qstr *dname, dev_t dev,
@@ -250,6 +268,7 @@ static void audit_update_watch(struct audit_parent *parent,
 	struct audit_watch *owatch, *nwatch, *nextw;
 	struct audit_krule *r, *nextr;
 	struct audit_entry *oentry, *nentry;
+	LIST_HEAD(exe_rules);
 
 	mutex_lock(&audit_filter_mutex);
 	/* Run all of the watches on this parent looking for the one that
@@ -303,9 +322,9 @@ static void audit_update_watch(struct audit_parent *parent,
 					     &nentry->rule.list);
 			}
 			if (oentry->rule.exe)
-				audit_remove_mark(oentry->rule.exe);
-
-			call_rcu(&oentry->rcu, audit_free_rule_rcu);
+				list_add(&oentry->rule.rlist, &exe_rules);
+			else
+				call_rcu(&oentry->rcu, audit_free_rule_rcu);
 		}
 
 		audit_remove_watch(owatch);
@@ -316,6 +335,7 @@ static void audit_update_watch(struct audit_parent *parent,
 
 add_watch_to_parent:
 	list_add(&nwatch->wlist, &parent->watches);
+	audit_free_exe_rules(&exe_rules);
 	mutex_unlock(&audit_filter_mutex);
 	return;
 }
@@ -326,22 +346,25 @@ static void audit_remove_parent_watches(struct audit_parent *parent)
 	struct audit_watch *w, *nextw;
 	struct audit_krule *r, *nextr;
 	struct audit_entry *e;
+	LIST_HEAD(exe_rules);
 
 	mutex_lock(&audit_filter_mutex);
 	list_for_each_entry_safe(w, nextw, &parent->watches, wlist) {
 		list_for_each_entry_safe(r, nextr, &w->rules, rlist) {
 			e = container_of(r, struct audit_entry, rule);
 			audit_watch_log_rule_change(r, w, "remove_rule");
-			if (e->rule.exe)
-				audit_remove_mark(e->rule.exe);
 			list_del(&r->rlist);
 			list_del(&r->list);
 			list_del_rcu(&e->list);
 			audit_rule_unaccount(r);
-			call_rcu(&e->rcu, audit_free_rule_rcu);
+			if (e->rule.exe)
+				list_add(&r->rlist, &exe_rules);
+			else
+				call_rcu(&e->rcu, audit_free_rule_rcu);
 		}
 		audit_remove_watch(w);
 	}
+	audit_free_exe_rules(&exe_rules);
 	mutex_unlock(&audit_filter_mutex);
 
 	fsnotify_destroy_mark(&parent->mark, audit_watch_group);
diff --git a/kernel/auditfilter.c b/kernel/auditfilter.c
index cf91ba6f3617b..0eaeae9fff7ab 100644
--- a/kernel/auditfilter.c
+++ b/kernel/auditfilter.c
@@ -1403,7 +1403,7 @@ int audit_filter(int msgtype, unsigned int listtype)
 	return ret;
 }
 
-static int update_lsm_rule(struct audit_krule *r)
+static int update_lsm_rule(struct audit_krule *r, struct list_head *exe_rules)
 {
 	struct audit_entry *entry = container_of(r, struct audit_entry, rule);
 	struct audit_entry *nentry;
@@ -1413,8 +1413,6 @@ static int update_lsm_rule(struct audit_krule *r)
 		return 0;
 
 	nentry = audit_dupe_rule(r, NULL);
-	if (entry->rule.exe)
-		audit_remove_mark(entry->rule.exe);
 	if (IS_ERR(nentry)) {
 		/* save the first error encountered for the
 		 * return value */
@@ -1431,7 +1429,10 @@ static int update_lsm_rule(struct audit_krule *r)
 		list_replace_rcu(&entry->list, &nentry->list);
 		list_replace(&r->list, &nentry->rule.list);
 	}
-	call_rcu(&entry->rcu, audit_free_rule_rcu);
+	if (entry->rule.exe)
+		list_add(&r->list, exe_rules);
+	else
+		call_rcu(&entry->rcu, audit_free_rule_rcu);
 
 	return err;
 }
@@ -1444,6 +1445,7 @@ static int update_lsm_rule(struct audit_krule *r)
 int audit_update_lsm_rules(void)
 {
 	struct audit_krule *r, *n;
+	LIST_HEAD(exe_rules);
 	int i, err = 0;
 
 	/* audit_filter_mutex synchronizes the writers */
@@ -1451,11 +1453,23 @@ int audit_update_lsm_rules(void)
 
 	for (i = 0; i < AUDIT_NR_FILTERS; i++) {
 		list_for_each_entry_safe(r, n, &audit_rules_list[i], list) {
-			int res = update_lsm_rule(r);
+			int res = update_lsm_rule(r, &exe_rules);
 			if (!err)
 				err = res;
 		}
 	}
+
+	if (!list_empty(&exe_rules)) {
+		synchronize_rcu();
+		list_for_each_entry_safe(r, n, &exe_rules, list) {
+			struct audit_entry *entry;
+
+			entry = container_of(r, struct audit_entry, rule);
+			list_del_init(&r->list);
+			audit_remove_mark(entry->rule.exe);
+			call_rcu(&entry->rcu, audit_free_rule_rcu);
+		}
+	}
 	mutex_unlock(&audit_filter_mutex);
 
 	return err;
-- 
2.47.3

