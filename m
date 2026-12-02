Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235261;
	b=e0Bo6cxo4r6gT4//P35l4ZWhZf1GEf/mIk7FlPUOKGbKtDchuiEPGTm7jAishaRHBCzz
	 0wPe5/FrLZRW6yvMD1d6jonDAsPaMT0om47JAKici0xGiUBP7vtiETJBM1faR/LwrB+O/
	 w0qQ3PKuQyZteQUOJcN2b57k78fw50BKOqzFyp1bAKIV/X1vqkNU129cOMpzMmBOnCUKb
	 XHJyggjpcmBOFD+QxF4UDPTq2jxm8Wsaw33eWU8WW6wKnlR07CgPlslKOWiiC2CzQoiCX
	 X1a/xK4f4lNnYmo53TXfvd3Wv83gtV7v/jR3tfBBzySMW5QMs1N3xHx1GPHzomVVxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTY8ydXUhsX7YMeByv2J/KlFzGYfEpCYqEkfH5bDxiA=;
	b=SJqRwJx2NWWvUKy35oFUQIHuJoEIyuAzAsQEQTIncFFLcYMBYfI9lSMKEZDpob1kj3hM
	 j+PrrCOUsUu8CF9+yQb64SfSQ/IsIPw8eILe/wNCNzDv8uj1TinkAUN4Ev3CRG6isgHFF
	 giVAqABbYJqvF+33OHYZjaXZCd5VjUcgGuuorJhfAxUsvRuHL51gZCuo+5NdiIZPHF1fH
	 /1QuYhK577utqV+IhQ5J2sADviBSNw3CvdNwj6cGyNCm4W8S/B0UiFvCmLXNZkJNt+trz
	 AZ3Tsz39KRciOsIQZwIbTmG9QvVVSQJEqgce6OODKj/01btyAHiw4J0PTJ5urYNyAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M98HLkyC;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754D6606A322
	for <audit@vger.kernel.org>; Wed,  2 Dec 2026 18:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M98HLkyC
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so3812310a91.1
        for <audit@vger.kernel.org>; Wed, 02 Dec 2026 10:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235261; x=1796840061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sTY8ydXUhsX7YMeByv2J/KlFzGYfEpCYqEkfH5bDxiA=;
        b=M98HLkyCGcZZ8Wuowrr/et+Z3L88KDRI2fZmhadwbnGS+SUIPiKPYXMHRDERMa4dFg
         ylTnfWAbLlfHnxGJocMRpevwCYu86iz+q0sBMW7SkEf265LZzQnQrFThlGR2dwzBZfdy
         FbrJ80xSEL5trUB1L8yYJSbX97oyGHMA5WXCtyNk3I4edI4HIlDAlW/BzcvQD2stgE1R
         k4IhfjRmIEHNvjeaWtwrH7RRP50ZBIMYf6IznQR9NEXsU4WFtFHGX6hi6A35GZRoV2s4
         m78gh4HAZtjFs5onWN0JvHGcJYpxFNHjMAGLTRJX2bU5bcwttGmnXKo4TP8UMOUw6jOA
         A2Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235261; x=1796840061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sTY8ydXUhsX7YMeByv2J/KlFzGYfEpCYqEkfH5bDxiA=;
        b=hQU2YE6G8VB0TmSSXscabC8B/3HPH6YEOEe1h+mox6D/cbR1azKeUmt0/NbrCLLyjd
         wrC0WcrID18Wagp+sWMWPXfcReTSHABnrWUpKYrVivVVQ2ZGXaXdzf/gaebCMoTvQW0+
         wmSEYOJHMeOoVTTr0b1hKDbNbl4paNNX2cLZ6hna775ZoyBtoA2/KpUgFsUFgbaN+Jp2
         pZ8eSls/EwxRt172faE5a1BsTGs8XJltIekn3BhJssyv76OgzC4QFJimplgUESd/XueH
         4YzBFuLZRoqejUYBIYWVlBQHUNs7PX9AF9UkOEyQlEJ77k8HYyJHHy+4/BirOUrjrQs2
         JcZA==
X-Forwarded-Encrypted: i=1; AL+hErFujzimvtYKlE8St20dHN0OgWJ48LzlZKE6ZvCnaGXtcztExEnhO4sp0m/hGqBbGxsoc+TWPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pg2VTGIPzWdflH8PeVBTNgn8gR9SSEztcrOkIizvBhgSUqo9G
	QwT9SjEZZnSrlBZq8PDs/bkuXuEJwtq19mgjz9E1fTwXaTX55Gcba7q5
X-Gm-Gg: AZFdTZeTswbwCBIH96RKZ9woxf9fFgWRi7x6k1FsfKoWSR4M1jy1h/t+RGF9v3y+NaF
	mr2/LR0DxOzK5uFWilK2UwlAJanvpY7QKaxF6MmDIhE6lFA2wgCN08773fQBTkbBPT2kjFK1Ir4
	OvwTsOF1nB9QuQYAWuIsQEAuhqzerWMMfT2lj4d8XS6yskDa1IVQxeK/M1xArPNSL2OgfXTupNz
	6IkkU3o+7Yq5y0azNlUlcvFkPV76JcPHa7F7zT9l8qPva3YrY9Wn9DA18Zo01tRr3bLJ1nUpt0W
	oovhPaGzKo/48Dl2Yiuo6dPVkGFMSeWr9qYPPwCwiWjthSJviqy7HB0knUYkLIw7X0bfJHJN2qO
	MEnGh9InqjtNHlifBwp+C8ankDJ8UQVgodiHSFWBkypL3N56Jts488LWXZFJJMpU955QCLyUimW
	jmjm3tGs7ZXw1OBt8LbHk1lfyAijoeTuWzmSJenQqGiUWKlUk3I250rYJAofUuEQth24PkEwypG
	zdV474qsNadsgXEM5Q8Qz+JrQyhVb/StVGLN5zTtrIJ0t/kz7SQoxPMJhgnhm0gWgKXCvMEmxde
	0ksWu5InyqC7Y4up6uG2aNsrBWUZRrAgP02PnpXeU7bsSgtTamW2fgUc
X-Received: by 2002:a17:90b:4ec4:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b41c900858mr38296995a91.15.1796235260793;
        Wed, 02 Dec 2026 10:14:20 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm205418a91.17.2026.12.02.10.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:14:20 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Eric Paris <eparis@redhat.com>
Cc: Jan Kara <jack@suse.cz>,
	audit@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] audit: use rcu_access_pointer() to test inode->i_fsnotify_marks
Date: Wed,  2 Dec 2026 18:14:12 +0000
Message-ID: <20261202181412.4163569-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

handle_one() and handle_path() test inode->i_fsnotify_marks for NULL to
skip inodes that have no marks before they look up an audit tree chunk. The pointer is an __rcu
pointer that fsnotify_detach_connector_from_object() clears with
rcu_assign_pointer() when the last mark of the inode goes away, but the
tests read it with a plain load. syzbot reports the same race on this
pointer in fsnotify(), which does the same test:

  BUG: KCSAN: data-race in fsnotify / fsnotify_detach_connector_from_object

The race has no functional effect: the tests only compare the pointer
with NULL, and audit_tree_lookup() then searches the chunk hash under
RCU and finds no chunk if the mark is gone.
The plain loads still let the compiler tear or reload them.

Use rcu_access_pointer(), the accessor for testing an __rcu pointer
without dereferencing it.

Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
Link: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report (in moderation, not sent to the lists) is about the
same test in fsnotify(); its fix is sent to the fsnotify maintainers
separately as "fsnotify: use rcu_access_pointer() to test the mark
connector pointers". This audit part was not tested on its own: the
test program for that report does not run audited syscalls with audit
trees.

AI tools assisted with the analysis, the code and the changelog.

 kernel/auditsc.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/auditsc.c b/kernel/auditsc.c
index 552ba9f..ed5e70f 100644
--- a/kernel/auditsc.c
+++ b/kernel/auditsc.c
@@ -2065,7 +2065,7 @@ static inline void handle_one(const struct inode *inode)
 	struct audit_chunk *chunk;
 	int count;
 
-	if (likely(!inode->i_fsnotify_marks))
+	if (likely(!rcu_access_pointer(inode->i_fsnotify_marks)))
 		return;
 	context = audit_context();
 	p = context->trees;
@@ -2107,7 +2107,7 @@ retry:
 	for (;;) {
 		struct inode *inode = d_backing_inode(d);
 
-		if (inode && unlikely(inode->i_fsnotify_marks)) {
+		if (inode && unlikely(rcu_access_pointer(inode->i_fsnotify_marks))) {
 			struct audit_chunk *chunk;
 
 			chunk = audit_tree_lookup(inode);
-- 
2.53.0

