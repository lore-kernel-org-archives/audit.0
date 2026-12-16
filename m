Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452269;
	b=F2D7vCzmjx9WhIkgYdH71xouaCDZzGEEoddLyUfFxFP4oxtlXxtWzo7A3dHbdBp08H6Q
	 y3eguijxeUfNcnRIB6SJIGQIStbQwN770eSOM91qqcwyctuDHIb+IephoIkXjL2xwNw/T
	 wUgZZUkOCL1hawummJf3nUXuI4vjTkwsPLiwucgsLUuFK+gLVQZkU/s3ax18uD6Deuc8C
	 n7EK+qiiqf19I5451EB2q4kuHYJu5v67ycL3jq376quRQ8fZZTXYkNhj3/K4JHauVzINW
	 8Vj/453E2YqUtg/+0KK7wkiSCwzBH0KweYK9EmlZqe/B+8/PJXt8kFfOAX3uO3YjJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452269;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=6TqpiSvl8vkPaH+SrfM2gbUZDFnluwXrNGm9hNZY9Pc=;
	b=fdeGNbtztFp/1GSo01De+Xms2tyGMHDj2tQaQ3ELOl8wWf5en5PovATlywp3M18hRLWS
	 ertYeXCAO9luVgWJMXHOmmenFxkwzZNPfbhwjMkwtbeoulIHYxSN8s6iRN8AItFGUWmdk
	 vYfqqmw01BeJb746Y7zvTiI4fLM4VDb2UoAjo47qnpqSm4jcLoCIrqq3UyAcmyaPw8iuU
	 na7QVO2exmNTeUqEdyqyh9h11sSX4/P47TeE9ZLHXSV2nPuX4CHg7wgbsuOTPAgIKDx5R
	 n7AUxsNT+vEEWiA7fAZrdjLhQiQOGnqNMEywKOGWEBxzCqsOpCstJIllwUL8QXyu8hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WHRRX5jl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LtUmicUH;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95AE60A2637
	for <audit@vger.kernel.org>; Wed, 16 Dec 2026 20:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95AE60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WHRRX5jl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LtUmicUH
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 4D022130017C
	for <audit@vger.kernel.org>; Wed, 16 Dec 2026 15:17:37 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452256; x=1797455856; bh=6T
	qpiSvl8vkPaH+SrfM2gbUZDFnluwXrNGm9hNZY9Pc=; b=WHRRX5jlKzONbCgCqT
	05AW++Ao86xCUr2AQA+2SC36r4wjREor0MDuubffBknhMRA6T99emJId0o3KtmyA
	W3qJMU+a5yLJoUa/cMrF9kyn8l8Ifwf8dUgSy66qbL/+akB9Va2vBwH/NWaRgjRN
	Tt4Rpi+vqCIRfFjZRQogqYoVF51MtzjLYP28bOCINlONM/EwKPXIuRenCZ9xoEUG
	/NsO7U4Z732TRAoTCArzrYpLImdh/uJTl28HfS8u6oTipukMzoa2r6yiR2yNfjTI
	Ld0xcLXTHZnbMxNx9Tnpv7UKvEZHAcFyg1uRbBd2HoBbhJYu8BEAwR9hx93ngdnq
	3slQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452256; x=1797455856; bh=6TqpiSvl8vkPaH+SrfM2gbUZDFnl
	uwXrNGm9hNZY9Pc=; b=LtUmicUHJETOpVMMGJ1o8gp2g3pgpEN6PL/tHZ3G1H6k
	AMQldZzvUpdPn44rstmS4Nr0NJp2UYIPm6HpLADw4eECVolVtvTI3HZP/5laiPpW
	PtByxJlJIishI2KSgeFskTqC8a7IHDNvO0VJfk+Gyaz5XcM7CO8Nq6qZ2fZ5/ej9
	q5fLAcuM8oxVQppyzRzBsv4o0sFLzQ6QE/WBFCW4kKzyuW37O/J/Kwys8iIzmv3N
	iBFwv8MXfA3QUzjkXmUmqZmJLXGpZ0woR7W0/BY0mmsGy4nK8i7XWaOX5RToSgJ9
	Nj+SBwICAH3TU6e3HBOJa8A8+BVpgW52G0bBVwwuzg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452256; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGF1ZGl0QHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:feKE9UhvCMeQyBbAIng7qsstAhTcrsSH0VxIjmoDmLB9Mve
	6H04+aZ8Ez4h6AsfM/zsHvvl8QSw83FU5zdKjhaGg2WZW1sSEX6sKWVX6DxB17ar
	dbdnxyp3TlBx7Ksc8vt36YoGMlLBTJ0RizOtCp/ljMWT7YIunpWyG7PoX4JCRCoM
	lcKVJDqgXbhbr/7kaMfoCJ2JQnse7ZK+BmrQbmFXyMxCYmFzi1uyiD5A1dPZAgvm
	EBXrZAZWSaskLQYs6VpJ5OQiVzkhNLuA7rOYhbIJJbEM8V6C1peccvqaB+wi4Hha
	AB33AjxCoSh8iWC/D55/BioFjtMFJLTnZi9RFWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:8pS/mtNJKIsboLDc1tV3w80WKI67dupB9h2R4dE7xHI=:HytiHqYr5SasU3qbzliJYsAcPnCd8e2swPZHUx+TgTY=;
X-ME-Sender: <xms:4PEiawM8aD1Ch_99C1VWXfD4qbPGJNpySm56D7AgO8kOftQxBTAsIA>
    <xme:4PEiaxwTn5MGnvbGdER6efS0pyJOssjWNJrEpIZ0Ls0F9N69fmMA-Taa4u7AkW2vC
    7Rz6q6rsYwKTa3cqXlYfpjrGTzXGkCYhHjgFfX9McyNKy6PUNYnlt8>
X-ME-Proxy-Cause: dmFkZTFuuQZRPTMudi08/dcWxjG2r8H/UwyM96SZKfmLMN++QsFe7nvCrJETyXLcVRc79P
    GQjdP1DiyDtJY/rr0Sq8aqS2u4gWl414ALTDIvCQma60QGMsd1cpPBsjWkwtw8MkxT5hRW
    tTEdu1vJ+OADDRIYqzVNTxR4BtbmPQW5zXdSHAjo8w++w6/7fIE2Ery23EUp2KDI46eevF
    oorheABWGEmBfMkOw9ozGerX/8u8BDWMuQxInoou9Zr+YZyupbFfgbGpqKVQGQVdMSm4ZM
    WJgxWGy/89A8iS5SkAoeZBH4hgchNFxmr37dfKfGiVaUYywDj657C9dq59zhicx2N3Exh7
    HddLMsAKBNqalXwK/08bNi0l9Zt5GoNTP8IYuALOl+mxSyPAREHi6plYKk58WqXn6mrcGy
    q+y2e8zu2AeWnAS84tLb1AnF2XzGsWNmprxII2PnUPHvyucjlgxT1Npqnfjt4+FxyTdCzu
    a+eDbmunrcgGrmkZx7BeO8GoNjeBpH97iXFBFeIxyXbsMHjyal8tgp5kv825sGu0FBhJmQ
    UDEopiBUDiuCoJfs/wx8kpNHwcHaw7BbqoPFiUhUagmz+yGdzWoXXRb4nXrGmnORwGM4yl
    LhLEHPMTVBFp6mw6R3zXAQxP/d2kTG4HJ+jkSTWZnsvAKX1yD91XYi0+j4Kw
X-ME-Proxy: <xmx:4PEiayYQ6UAYfyR77ZHTef0QfpCKVVZVtwv_-RqtOSfWfc-S8t4R6g>
    <xmx:4PEia-VdwuIS3clEGaiRfwZO4liBMeccgOltD_o65kUg3B2yxm1edA>
    <xmx:4PEia4gAc6iXgfunaruzpNRvRdYxttshb9hxs6l58ZC-L4mTngOCwg>
    <xmx:4PEia0urQnAbVY3N-gMOfyEPf_TfQBUxssF7gIwEsgfS9GE90FycOg>
    <xmx:4PEia5Mc0-Sto0rtjJF3iIQRUaJ_SVn-eRpvup_mdIYbzuzV53XAUG9m>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4C247B6006E; Wed, 16 Dec 2026 15:17:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AzYAF5TvELhk
Date: Wed, 16 Dec 2026 15:17:16 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Paul Moore" <paul@paul-moore.com>, "Eric Paris" <eparis@redhat.com>
Cc: "Alexander Mikhalitsyn" <alex@amutable.com>, audit@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io>
Subject: [PATCH] audit: translate the ids in IPC_SET_PERM records
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The ids in audit records are those of the initial user namespace.  But
IPC_SET_PERM has the new owner of an IPC object just as the task passed it
to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
that's the wrong user.  For example, it logs ouid=5 if the owner is 100005
on the host.

Translate these ids like the others.  An id that isn't mapped is logged as
4294967295 now, but then the call fails anyway.

Fixes: 1efdb69b0bb4 ("userns: Convert ipc to use kuid and kgid where appropriate")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 kernel/audit.h   | 4 ++--
 kernel/auditsc.c | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/audit.h b/kernel/audit.h
index 7640d2c0fba45..01a41e0c35903 100644
--- a/kernel/audit.h
+++ b/kernel/audit.h
@@ -171,8 +171,8 @@ struct audit_context {
 			umode_t			mode;
 			struct lsm_prop		oprop;
 			int			has_perm;
-			uid_t			perm_uid;
-			gid_t			perm_gid;
+			kuid_t			perm_uid;
+			kgid_t			perm_gid;
 			umode_t			perm_mode;
 			unsigned long		qbytes;
 		} ipc;
diff --git a/kernel/auditsc.c b/kernel/auditsc.c
index 552ba9f4fb0a5..ceb886742fbd6 100644
--- a/kernel/auditsc.c
+++ b/kernel/auditsc.c
@@ -1398,8 +1398,8 @@ static void show_special(struct audit_context *context, int *call_panic)
 			audit_log_format(ab,
 				"qbytes=%lx ouid=%u ogid=%u mode=%#ho",
 				context->ipc.qbytes,
-				context->ipc.perm_uid,
-				context->ipc.perm_gid,
+				from_kuid(&init_user_ns, context->ipc.perm_uid),
+				from_kgid(&init_user_ns, context->ipc.perm_gid),
 				context->ipc.perm_mode);
 		}
 		break;
@@ -2592,8 +2592,8 @@ void __audit_ipc_set_perm(unsigned long qbytes, uid_t uid, gid_t gid, umode_t mo
 	struct audit_context *context = audit_context();
 
 	context->ipc.qbytes = qbytes;
-	context->ipc.perm_uid = uid;
-	context->ipc.perm_gid = gid;
+	context->ipc.perm_uid = make_kuid(current_user_ns(), uid);
+	context->ipc.perm_gid = make_kgid(current_user_ns(), gid);
 	context->ipc.perm_mode = mode;
 	context->ipc.has_perm = 1;
 }
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
