Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459370;
	b=PMZG/yKhmDe2TR4waB8UHX5MXgWtoDcOTkIkGqEn76HCy4uePvOn0RhVatKJqj9iw2nK
	 FVkzYXbJLCxNBqk2LA3k/M3edLJoSkEfQZHCvnK1GWqNkg5+lkaIpZsEZ9Wih6j0p+WUh
	 +gnXAx7PRZVyTQh2Vz/akS+nPlOXmDH626LlEq8iaeexTv5FsSskYw5SOKPF6mzJ5sx0f
	 xhOr2UqjjZ2jJOYFjK5gHK4rnfAWmkOFzMxVivKJnXlsenZsly1M5cpaAoavcjcJobtBe
	 rmf0JEeIaas1eJMeSPYTNQ/ehWIXRr29dn5RP922SkTx9CR7U5I2e4J6kvJTZ7YJ1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459370;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ktc8Wtfnz1Bct298IrIA/ezwjQMbXCKZGluRN45W5ho=;
	b=EtER6hUYNJTCZvlcPF1mbNfh9aAAdrER4YV8C3pOyioJVhfKgHyCfKcdZKWo5lA/uqpI
	 9/tilusogg2peRMTPYbcD9hFpakfOJpLlsX0UMN2CS8fNVtXvBL5xAfWNtAiyThTAVrEV
	 Zau4J+Ff/goYr17df5/YBwwLPye1oM/Qk9HOTv1zDN7iClsViHExM8LdEoYVQZn3oZekM
	 3kQEEgokjkQ0on0DUNzdcmbi3lI0z1Wa+TcgIX1SInQfWJ4mOGTYc9HL7B3Bel8eQGivl
	 PJ6bpsWRNs+h+S5eurl+qDHYNfp50mN02XpPdnXIQEe4sVut/IBF18SFd4z+dVo8fOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pXhwy5ZC;
	arc=none smtp.remote-ip=91.218.175.96
Received: from mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630EA606A320
	for <audit@vger.kernel.org>; Wed, 16 Dec 2026 22:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pXhwy5ZC
X-Envelope-To: audit@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BQb/ftmNcm7a04Az3Z+Jgr81lwLwo1SMVLpgXKYCLCk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797459366; v=1; x=1798064166;
 b=pXhwy5ZCjM4EmG0YNBNeebTAsp9UdFZZ1fkwIUolayr22ruA8TWJuN4ofON8UH+dMUKnOrv0
 wAoBzwchVLTr/I8JX2pnnuBVDw5yZ0obEkmJiLCrSgQLC7aC5G5tccCKAZlypSPpVCM7mfD/Jsm
 HCPyr/WN13Lub/knTeuXifMw=
X-Envelope-To: audit@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5da09c49897d44f9;
	Wed, 16 Dec 2026 22:16:05 +0000
X-Mizu-Trace-ID: 5da09c49897d44f9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 22:16:00 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: josef@bacik.io
CC: alex@amutable.com, audit@vger.kernel.org, eparis@redhat.com,
 linux-kernel@vger.kernel.org, paul@paul-moore.com
Subject: Re: [PATCH] audit: translate the ids in IPC_SET_PERM records
In-Reply-To: <20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@bacik.io>
Message-ID: <4C5A2597-30AD-46A0-8B58-3109D30E9394@linux.dev>
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 16 December 2026 20:17:16 GMT, Josef Bacik <josef@bacik.io> wrote:
>The ids in audit records are those of the initial user namespace.  But
>IPC_SET_PERM has the new owner of an IPC object just as the task passed it
>to msgctl(), semctl() or shmctl().  If the task is in a user namespace,
>that's the wrong user.  For example, it logs ouid=5 if the owner is 100005
>on the host.
>
>Translate these ids like the others.  An id that isn't mapped is logged as
>4294967295 now, but then the call fails anyway.
>
>Fixes: 1efdb69b0bb4 ("userns: Convert ipc to use kuid and kgid where appropriate")

please read sashiko

>Signed-off-by: Josef Bacik <josef@bacik.io>
>---
> kernel/audit.h   | 4 ++--
> kernel/auditsc.c | 8 ++++----
> 2 files changed, 6 insertions(+), 6 deletions(-)
>
>diff --git a/kernel/audit.h b/kernel/audit.h
>index 7640d2c0fba45..01a41e0c35903 100644
>--- a/kernel/audit.h
>+++ b/kernel/audit.h
>@@ -171,8 +171,8 @@ struct audit_context {
> 			umode_t			mode;
> 			struct lsm_prop		oprop;
> 			int			has_perm;
>-			uid_t			perm_uid;
>-			gid_t			perm_gid;
>+			kuid_t			perm_uid;
>+			kgid_t			perm_gid;
> 			umode_t			perm_mode;
> 			unsigned long		qbytes;
> 		} ipc;
>diff --git a/kernel/auditsc.c b/kernel/auditsc.c
>index 552ba9f4fb0a5..ceb886742fbd6 100644
>--- a/kernel/auditsc.c
>+++ b/kernel/auditsc.c
>@@ -1398,8 +1398,8 @@ static void show_special(struct audit_context *context, int *call_panic)
> 			audit_log_format(ab,
> 				"qbytes=%lx ouid=%u ogid=%u mode=%#ho",
> 				context->ipc.qbytes,
>-				context->ipc.perm_uid,
>-				context->ipc.perm_gid,
>+				from_kuid(&init_user_ns, context->ipc.perm_uid),
>+				from_kgid(&init_user_ns, context->ipc.perm_gid),
> 				context->ipc.perm_mode);
> 		}
> 		break;
>@@ -2592,8 +2592,8 @@ void __audit_ipc_set_perm(unsigned long qbytes, uid_t uid, gid_t gid, umode_t mo
> 	struct audit_context *context = audit_context();
> 
> 	context->ipc.qbytes = qbytes;
>-	context->ipc.perm_uid = uid;
>-	context->ipc.perm_gid = gid;
>+	context->ipc.perm_uid = make_kuid(current_user_ns(), uid);
>+	context->ipc.perm_gid = make_kgid(current_user_ns(), gid);
> 	context->ipc.perm_mode = mode;
> 	context->ipc.has_perm = 1;
> }
>---
>base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
>
>

--- Thanks!
