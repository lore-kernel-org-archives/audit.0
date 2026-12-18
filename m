Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588808;
	b=FhydE+3FcZ3RCWbcYMVOJntssrj5zNAqxzBbjhrdy8XTS3Bchr92tdpxGr/JoQ97Btyj
	 XfQ4ISbveibtsnxYCQFkyF0ixPj12fIaUFlTgGZapbpbt4d/jGgx/F6bvMLE+SjRGKtmJ
	 kMBiAbHfoL+RpCsOJymfcIuyPq2VYOEe5/zVTTAgL1HUYNVXSYR9WVUsAPQX/stm8mDMP
	 RhS6MRLMHaOqZfuZdAa7ZHPYWnwxg7R8C+u9oYvGH8aZyGoELOQV3aAt+dZ2fJ0c+YqEZ
	 zAHrb6MMI6hxjY4C0XoNyrmIl5ni5Pl6OV7s/zhhiod2NMm2Oyj/2V+dw/HEcb0tcHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=n+dsv51dnSUBb6hw8LGmodP+bY9tQuONTQEQlQGmR5I=;
	b=eOpXmaa3ylK6oFbakTVUNJY8TtP3JqMqdg46zrwM2f/Z+WZJnnFlhPXY6DkrcmjRIIP3
	 ojYupNawyF3NvzneW4cD9AlEH0P0uNduPNgi6gxAu5pd5vW8psLeou/xAAVRBSy77RTe0
	 qE9kLxiQ/64904fS6eV+MAzh4J/jvllO/3w+Jf4gkpf619l2XVsXJNjYCpOv52ZfksLYp
	 RXAmHngsUAwj0vGBV2Q8rfzX55KheIHZB6hG0VoIhbSaZRUBlk0APxZH13w9GGAifoO1R
	 lWk8bLQ1xslE03L2WdugQZn2nC+xwckD/whMrd5FX0RsQ8SPGvb+6ljHyDvEYkKwn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=feEfcKsr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DB1606A32E
	for <audit@vger.kernel.org>; Fri, 18 Dec 2026 10:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DB1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=feEfcKsr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so4053835e9.0
        for <audit@vger.kernel.org>; Fri, 18 Dec 2026 02:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797588806; x=1798193606; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n+dsv51dnSUBb6hw8LGmodP+bY9tQuONTQEQlQGmR5I=;
        b=feEfcKsrg2PIoiUw2Kbp9cUk5ldFvyp6KelSc8RTxdtkyuSn/xhp5FkpFFJmSO7APU
         rIPcS/WmuVkodVm6DqWTABbo5Cl8HvDwaqiAJbmEpdEVz1ZlBE9GwCI6mxDL8+0Q6Ak5
         Rc0rUEit8cuGGu0agk0G3xY1gT/jcyO/aoU29cXldHIKfHrcTHsCJZ44IIfNabF5ll0X
         W3N8A7y0Km6lE0jBQxSHj8LwsAZAY6wFmHye1Jzt2dHK1BSdMpcbr75t/UwE4uWZqCD6
         sjqGyfE3OC8VWnwa6rH3MTvHHQ89pd5uNvteNBAa56W7ooaIe0W1yG2bAgXTkyK1ePav
         kQ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588806; x=1798193606;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+dsv51dnSUBb6hw8LGmodP+bY9tQuONTQEQlQGmR5I=;
        b=Px+doxUKmBf5zS7fY02qI30XzjQcYDnP8IofsU/tFDNj3bC4Kh8FTvCBeFllzMn3J3
         oWlLR+kM7J3b0rYWdkbEK34UZXB0cTf/ziP34Zp07gZNYwlWaFXbga0ajl0m8auvCzbR
         eJnWgu4Doc/IosWLYnXZAl5WvXHnB0fxV2U3K6ZX3vyiaptQJ8t7mdJ+0beunDwC/uKD
         snPI11U/vdMBrY8fL7S56zhRrJQKJqXSFoGaSBIrMB7dkl46syV7fODgzo2IqV4u+s4K
         iYz3cDPAZ1e+fQPSdCVvO/WFVeXaskKHuAfh2y4tJTty82cGww1aehEpvAjeKzt7jQVF
         qqtg==
X-Forwarded-Encrypted: i=1; AL+hErEz0543sC+hHLX55cZX7A1TQSxOEJ5OoNSvf28nzLiTyyClvJDJMkfDf9xXvcWRUhMdMe448Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQo3nHcJL2SoliyfLlHeX05A0GTmVKKPiqj2TI3Se/mG0f2LE7
	AkeWKERxd8DWTE2Hs4/dHpgoBcqlDoB3xP27NuN7j2FWG0/Ca0Qc6d6niHgY7jqw6TDj
X-Gm-Gg: AZFdTZfoouHFij3IaeCP5h9JojDLtlaPKFKAZ+zlFNYukuNKWkU2IPaN0dWKtAMKYc2
	lugvIvV9Gzwdo/0xdG4eH0L460YAz6uo3IQA7NND1BF6SgwP0naHZfL9Cw4jHxcQLgN1oTjHB7i
	sbynyFTTWN23CnQ3GFmAcsDzYP5UgWhOsLkTqnxN5nEjcKCs2mRNoBQJ2JCYkKYWCs1oNiMrINu
	FWsVjY2Y3KrTO2YupeX+VLdBOLLokuowuuZdUHamXC1nSswuSui6jCyQwvQH7mjukd/qObAOSrr
	vytV5D0U6+6s3dh5yaW4+qbojJsuIQjR9mj+Vte0EN7WBhB3dSKiyozy/GduezRWgf/3Jr8XmeM
	gIz6YzZiu0wrl3AiYZFi3i98QdnmL/sZf/Sk0YnPNYeEIFjrV6o+gQ9IVv2TsKlFC8AzDhtQ0mr
	5OGvYqcuPJYvjJ1sDOFWQi7kDiTC8jv+YZAbtK0HGkxM1ekbTS5bTpJ2zehcdblsl69uKr7Bzq6
	tmYbhB1vh5n1m2UB/CcDTzobdlf0WtsZuDjF6/xWpftRLAqHh1EqJRjZR7AQ3Hp8HlO3OJfDl+W
	og7CshiVm9TsT6i1PpTsXweYDEKwN6kqYm1j9xx+EowAWlWivxkxMJ/VzfAUl8HVGXq2Sb1l3qX
	CHx25E4e5tQOhh8yxVd3a9eFcBhVZWg==
X-Received: by 2002:a05:600c:3510:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd9e0698f7mr81678395e9.1.1797588806171;
        Fri, 18 Dec 2026 02:13:26 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm29182755e9.3.2026.12.18.02.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:13:25 -0800 (PST)
Message-ID: <b7e5e531ff7c4fa5d274ecee96cb03c9aec6f1f4.camel@amutable.com>
Subject: Re: [PATCH v2] audit: translate the ids in IPC_SET_PERM records
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Paul Moore <paul@paul-moore.com>, Eric
 Paris	 <eparis@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:13:23 +0100
In-Reply-To: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
References: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 10:32 -0500, Josef Bacik wrote:
> The ids in audit records are those of the initial user namespace.=C2=A0
> But
> IPC_SET_PERM has the new owner of an IPC object just as the task
> passed it
> to msgctl(), semctl() or shmctl().=C2=A0 If the task is in a user
> namespace,
> that's the wrong user.=C2=A0 For example, it logs ouid=3D5 if the owner i=
s
> 100005
> on the host.
>=20
> Translate these ids like the others, but only when the record is
> written.
> Somebody else can write the uid_map during the call.=C2=A0 If audit
> translated
> them before ipc_update_perm() does, it could log 4294967295 even
> though the
> call succeeds.=C2=A0 Afterwards, if the call succeeded, it always gets th=
e
> same
> ids, because a map can only be written once.
>=20
> An id that isn't mapped is logged as 4294967295 now, but then the
> call
> fails anyway.
>=20
> Fixes: cca080d9b622 ("userns: Convert audit to work with user
> namespaces enabled")
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> v1:
> https://lore.kernel.org/all/20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@b=
acik.io/
>=20
> v1->v2:
> - Translated the ids when the record is written, so it can't race
> with the
> =C2=A0 uid_map (Sashiko).
> - Fixed the Fixes tag (Sashiko).
>=20
> =C2=A0kernel/auditsc.c | 8 ++++++--
> =C2=A01 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/kernel/auditsc.c b/kernel/auditsc.c
> index 552ba9f4fb0a5..c1a8266f69e80 100644
> --- a/kernel/auditsc.c
> +++ b/kernel/auditsc.c
> @@ -1390,6 +1390,10 @@ static void show_special(struct audit_context
> *context, int *call_panic)
> =C2=A0				*call_panic =3D 1;
> =C2=A0		}
> =C2=A0		if (context->ipc.has_perm) {
> +			struct user_namespace *ns =3D
> current_user_ns();
> +			kuid_t uid =3D make_kuid(ns, context-
> >ipc.perm_uid);
> +			kgid_t gid =3D make_kgid(ns, context-
> >ipc.perm_gid);
> +
> =C2=A0			audit_log_end(ab);
> =C2=A0			ab =3D audit_log_start(context, GFP_KERNEL,
> =C2=A0					=C2=A0=C2=A0=C2=A0=C2=A0 AUDIT_IPC_SET_PERM);
> @@ -1398,8 +1402,8 @@ static void show_special(struct audit_context
> *context, int *call_panic)
> =C2=A0			audit_log_format(ab,
> =C2=A0				"qbytes=3D%lx ouid=3D%u ogid=3D%u
> mode=3D%#ho",
> =C2=A0				context->ipc.qbytes,
> -				context->ipc.perm_uid,
> -				context->ipc.perm_gid,
> +				from_kuid(&init_user_ns, uid),
> +				from_kgid(&init_user_ns, gid),
> =C2=A0				context->ipc.perm_mode);
> =C2=A0		}
> =C2=A0		break;
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
