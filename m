Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903517;
	b=RZMXy9jrfHc2eSUGLciFlI7snvGbdkh6qDO8SaUIRJfpJvZzRYA26uChlf4ybs8v4NaC
	 hP5Wllg71EEOjLKJZ+LKM8lmXAe3SkywyY+o3PD7REgCXT6pc7an1Bnc0pR/EBQ2BCvpj
	 bjtSxjRap5/2Ll/PkoLr0oquRLYoLkWc7Dwh27afQKPdNXFFbOaVrRjzL1eIyjmgjtxTw
	 i+Jp6Op5i4DFbi4sqKNG8yDsrbRPAed+ijU291RQ2ZDtAHMl8SFioeFvAkvSYlM2oz1RH
	 A9a/cx/BuGifs4hnm+wRsoKATOBPTBJZ40JXJ5htDqNJ2d0xSzX0qOyKT5Z5HUjE1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903517;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=jSyT7spMxVwsdwm/VEvkOp3Y2DDV74l8GQoLV/NZGqI=;
	b=DEj/0g/uNeYGHmPjZ+5A6PSYcTu0E2TUZepVBvXsDNz+z7VTwgH5Y6ncuzIE+5tIZqeQ
	 JthDhwBmFX3vH8AepbD+tjrBZSNaLOu69DDgUHCVaxFe/JyhpRVMS1ezprU/rBEWhqea5
	 QrIDEPTEO5nOmyr7kebYRZaj28TC3fTUr7qYTEomSuG/elkFy+RBuk34fJpFp+TofBIL9
	 8wvW4xxB3HQH5WpJkPHoDzk1Ckw4tB098LO751uaWpSdCVVSb+nC7WQjGFs7RyMH0fRgn
	 sfIVCkGGv0nZbiUpRAilSWpvIiGUkVGo2yvLwZ/grph+McxFBKcVgGFklpeyinpGNnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=waI5Utbg;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1056F606A31D;
	Thu, 10 Dec 2026 11:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1056F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=waI5Utbg
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlWJn4BxzzMlsp;
	Thu, 10 Dec 2026 12:51:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796903513;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=jSyT7spMxVwsdwm/VEvkOp3Y2DDV74l8GQoLV/NZGqI=;
	b=waI5UtbgImTgUowcpCJyEwrK4b6bl8G0j+I75VOx0ar3pCqgbY4q2apULCMCgkfH4hj82n
	HX85E89bA0B4q1eRhVpy1NedsU20LWmemwXYNqtnO7vyxYb2rijDl2TtQdEaF/UvirtjSE
	6XmeTHaguLQwxwioBJKW3HyvxALq8FYZ2vj9+Xnm9CpluGeFksg39Lr6CY1wtct5Lgftwg
	6aqUKi7oHBwXgHZGKtlEwVvC8yCx26brRnKmmsuWoDYAoP/a5hSsUUOzPAJjvM4tq6lGVR
	OzplwZgPa0c/BUagH6kxux5LTzSHBMLiew8ECsDa1wQhYQw1+d0tBtZVwL8Dew==
From: Qing Ming <a0yami@mailbox.org>
To: paul@paul-moore.com,
	eparis@redhat.com
Cc: viro@zeniv.linux.org.uk,
	audit@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	a0yami@mailbox.org
Subject: [PATCH] audit: do not free the old rule's LSM fields from a partial copy
Date: Thu, 10 Dec 2026 19:51:39 +0800
Message-Id: <20261210115139.174315-1-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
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
X-MBO-RS-ID: 5268b56c3fd991f468d
X-MBO-RS-META: nu8np3dpjiau6hw74uc7oq7jhoisbatg

audit_dupe_rule() duplicates an audit rule for the LSM-rule update and
watch-update paths.  It copies the whole fields array with memcpy(),
which aliases the old rule's lsm_str/lsm_rule pointers, and only then
re-creates them field by field in a deep-copy loop.  When a field in the
middle of the loop fails to copy - audit_dupe_exe() returns -ENOENT after
the exe path was unlinked, or fsnotify_add_inode_mark() fails with
-EEXIST because the old mark is still attached at that point
(update_lsm_rule() removes it only after audit_dupe_rule() returns) - the
error path runs audit_free_rule() on the partial copy and frees the
lsm_str/lsm_rule of every field after the failure point, still aliased to
the old rule.  The old rule is later released through
call_rcu(audit_free_rule_rcu) and frees them again: a double free of one
kmalloc'd string and one LSM rule blob per trigger, with a use-after-free
window in between.

The trigger needs CAP_AUDIT_CONTROL in the initial namespace and no race:
install a rule with fields [AUDIT_EXE, AUDIT_SUBJ_USER], unlink the exe
path, then cause an avc reset (flip SELinux enforce).  A reproducer hit
it on the first avc reset in 2 of 2 boots, and the same trigger fired on
both failure faces: the -ENOENT flavor above and the fsnotify -EEXIST
flavor with the exe path still mounted.  The field-order control
[AUDIT_SUBJ_USER, AUDIT_EXE], whose aliased victims are deep-copied
before the failure point, stayed silent in 2 of 2, and an LSM reset
without a mid-loop failure stayed silent as well.  KASAN reports the
second free:

  [   30.004687] BUG: KASAN: double-free in audit_free_rule_rcu+0x1a6/0x2a0
  [   30.008485] Free of addr ffff888001a8bc40 by task swapper/0/0
  [   30.012456] CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Not tainted 7.4.0-rc6-00040-g07aa4b02beee #1 PREEMPT(full)
  [   30.012476] Call Trace:
  ...
  [   30.012613]  kfree+0x10b/0x3c0
  [   30.012649]  audit_free_rule_rcu+0x1a6/0x2a0
  [   30.012667]  rcu_core+0x55f/0x18c0
  ...

and the first free of the same object is done by the partial copy's
error path itself:

  [   30.223371] Freed by task 149:
  ...
  [   30.234440]  kfree+0x12e/0x3c0
  [   30.236275]  audit_dupe_rule+0x981/0xce0
  [   30.238580]  audit_update_lsm_rules+0x31d/0xa50
  [   30.241456]  selinux_audit_rule_avc_callback+0x35/0x50
  [   30.244455]  avc_ss_reset+0x1fb/0x2f0
  [   30.246604]  sel_write_enforce+0x3e1/0x4a0
  ...

Copy the fields one at a time instead of memcpy'ing the array, and clear
each LSM field's lsm_str/lsm_rule before re-creating them, so a partially
built copy only ever owns what it created.

Fixes: 3dc7e3153edd ("[PATCH] support for context based audit filtering, part 2")
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 kernel/auditfilter.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/auditfilter.c b/kernel/auditfilter.c
index cf91ba6f3617..1b2db3818412 100644
--- a/kernel/auditfilter.c
+++ b/kernel/auditfilter.c
@@ -822,6 +822,10 @@ static inline int audit_dupe_lsm_field(struct audit_field *df,
 	int ret;
 	char *lsm_str;
 
+	/* the copy owns these; audit_free_rule() frees them on error */
+	df->lsm_str = NULL;
+	df->lsm_rule = NULL;
+
 	/* our own copy of lsm_str */
 	lsm_str = kstrdup(sf->lsm_str, GFP_KERNEL);
 	if (unlikely(!lsm_str))
@@ -881,11 +885,11 @@ struct audit_entry *audit_dupe_rule(struct audit_krule *old,
 	 * the beginning of list scan.
 	 */
 	new->tree = old->tree;
-	memcpy(new->fields, old->fields, sizeof(struct audit_field) * fcount);
 
 	/* deep copy this information, updating the lsm_rule fields, because
 	 * the originals will all be freed when the old rule is freed. */
 	for (i = 0; i < fcount; i++) {
+		new->fields[i] = old->fields[i];
 		switch (new->fields[i].type) {
 		case AUDIT_SUBJ_USER:
 		case AUDIT_SUBJ_ROLE:

base-commit: ab8541ae9f34ad9254bad4cc9b7d611efe550e60
-- 
2.34.1

