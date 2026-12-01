Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159726;
	b=StpI+M/Spb37Y4VVX0xcSVYEWSKNFBOgWVEXkY7c2yd+Whlf6j4ly0HM3hq8nhrgfu4M
	 sKf6GjE1I4/wXmeJ+ve3bBpy9kOIxgx3P4Me5nvA6CPamwbn0/ebXTXx/KGTQW/uflnef
	 aNYT54pvkO1bgw3g8EAJuX6yj2bktnmVwz8RmJZHGUhiYCCuoRIFp7jqcrfAjSDwsc8Q4
	 QeKC1KZT0ARLyIb4nHd4Lo+EOJPeN+rL5JWMbRSzabg8rQ6i+FgoGMoTsFzFEbXjeijf6
	 x4uST449RltV+DTlKHN6cUVY/D27ndmVCdvCo5KeaqVseLNTEYuntn6O2AR2i40Icmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+f7OYYMYJAyjx3YKgZ61h4dYMbYPDUWMnOw20pF05jw=;
	b=ZEb/CQnnL4DS40qIYCaFedR+WGWTBDZn1VcDZKUoGktmkxV1w+1i38uampRG+abkABD3
	 RJETNaop27rwxoXsKZOXXnx8kjAGRKfd/snnBDfavDjg22uTmgAFZVYiW9LEW4THD/UqZ
	 vg10c+963w1ub1ylvXfr4+I+YL/q4JRWhF3iWp8rXNy6izw4kXJSfkrNjheIwgxM4Zsx9
	 G/nIZCpb4BGjIC7dbIYh7TSBE1/e97lC3IQYaDz3aT1oYPb56qx71Vf0abIqpAcNQHHvu
	 lkcoSIDyzMysadB5nsmo+KRfT+7t7mw/Jd+UhMpaVqXHdeq73EqJMzYouxZynISkWAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OrnLyNah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DAA606A31A
	for <audit@vger.kernel.org>; Tue,  1 Dec 2026 21:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OrnLyNah
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso5865474a91.0
        for <audit@vger.kernel.org>; Tue, 01 Dec 2026 13:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159725; cv=none;
        d=google.com; s=arc-20260327;
        b=aakmo136lk35l5da5TpR6Tx0OBDzUZw1IBqz/GBjwCRlpwgoIA0Dpj3xd63FqCLUcm
         BLU8UQORsX8x7FPczbWZIbZpJQRtDPNcG2lX2X55G3GvZSBrfLYh0SN3Tn0qNMQqcIWf
         TgFnA/AC4XwCoxL+/LbAwYhiorrtpWGBtF8k0RItHXepwm7SYXmdGkpYnauRAKnQWOtM
         U72392/OKCQ6P5lACIwkFxOFfy1XCna45a2nShQTcoifUKByCOTIF/IhyAynmFqOKCk6
         yU5XaJGwcXO88gVr/QzVfID5A+gu8NTHZVgBiJ2xNijf3za5LsQLTsnLr02l77v9KKUu
         rnOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+f7OYYMYJAyjx3YKgZ61h4dYMbYPDUWMnOw20pF05jw=;
        fh=seWg4BCH9tljWulEaULVCr6dGxA058A47/JbZaSc7mA=;
        b=LgcKn9LRD4GJaYGI0nauN26S71DbCC52/XowlROR2CVwDFY9sVjEcvR+r/9MfHGfql
         odqf1r22XYiJyY+OEXscg2p3t2JsBMr9C7ITjYrMHrXXpQVwDnB2Ssz74NmIZnYaCvRf
         yRIkMfeHzKr4msN0BjNhO6bDbqTwASODsNtcJQhAbdwodDOt329iuAUS46rLFc3oGlWW
         6NJa5ppi2SMysU9EkVv4TZEY9bPgrhtH2jThYUi5U1j0xXu9Ohbu3fGy5F5xs4wPpsCV
         CG0uU3zlantJqyj3E5O0MyLnkwJi3zDqtb/K9aulZjZ8qaEv75m7G+5ramXTSDE6Xvcw
         AXiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796159725; x=1796764525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+f7OYYMYJAyjx3YKgZ61h4dYMbYPDUWMnOw20pF05jw=;
        b=OrnLyNahyQCz9NKFhX69tUem8QZ+4DItm/DbtGCpOLTOOQEioUOf/pAig2mF8C14nF
         j26JxQhgFchHxdana72HIJUlayLJ6jOqfZfO/hhVtZ5oLd3Y7HcxvNE/HtBs5iweEZ5y
         hV/daeMK4IWhfdohLMMoE81YFuMBekCJ2cdNuEPGQ58UFSycSwiaHvPR/dx5YtDK93Jb
         eGDLAZ5N0ohyARsnGuuaSulkQJQJvsyqA+4LI6rZjTbu8khEKqqg4wBMtY3pJuLiDODP
         dbzlJBqaKEoR1hM3XBp+NJPh6oIy340/OIoWxdHkDp2H27QOVKRmuguhYsQspA7HQKk3
         shFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159725; x=1796764525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+f7OYYMYJAyjx3YKgZ61h4dYMbYPDUWMnOw20pF05jw=;
        b=yGTwkdiMb4mgG9ZwRSALgu/+esqFiKHkmeFu3B679BRD3qrcg8BVSSXc1mD1w7PwoR
         RykClnbzovo+dmxrNY7nfNLhhX+ZpvdQT05y7DKitk6LB6doACtprMHnuOnJLC7nuYoO
         TaHG1jki11Pjh/UHuhKrnOV7mUpY1vaNmb9qP+Ad9PTWs7aphDlAPKNysP1RiPhuVJua
         9w+onUiD0pGhWrrvrtIJXSbORj450EFruZ9eKcUkPrZCbvjQrK5FSQw2TzJOqRa6LNU+
         bdrEJlRNhp/wfhfhYJcCWA1/nOpUPXs/zOifNQXNqhvRSH4bKI4O0sNP0gNArQt+DekJ
         D8gg==
X-Gm-Message-State: APuU4Z/6c2SjTobfK2/pSxVQ2DdyYGKsSCQX0AkjszxzyoV1r0qHIOhU
	pJIekoRUCR5Y9oXIXGMSA6rLuzTemA8SWQrkknqkmwzHIx68AbrIk9P6W/NtzPQTIkSoAn5KdNV
	v4S6aotKlRLe7L+2Zd4mjXILOwTBxQuhc5mShYhLI
X-Gm-Gg: AZFdTZfp2bzBpMv83KkWrPQipjLBGwysnKNXJRNvHvklQEBUoaRu02c/iDt4vnfc8bv
	R48svm+78RXKxRO5f/b8jhILACnVsk8neUSM3Qu5RH3Mi0lHxD661TQhWT5PxkFHJOGv/tL2niU
	LxA78ohDYLF1H2T7x6mbc1D+g1RULV/o49zLLB5WAsjUIbtOFBV7ad6SV5CdQRqemb4WoHOBW6h
	L2BMpdONpwvfWY+9ir0yGt3DSNxnC3gVsDtV/GpN8UN2amsWTAXTIM2lpXW9+inaFBMDUfPG2TY
	82yyY4RvKftWwWDcLPRAwuqOdaQw5AfpUctjmT2OKpmiDRnRZLeSTxi4E8KLuH4M55H3Pyxj2vn
	zO0EUfP33G/r2Q1i9WTjRRyS+8oFA4tnGYbKUtjDqQ3tdkXG5hX36UQlpWZXxEuhIfp7u
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id
 98e67ed59e1d1-3b4f983e5f7mr16255308a91.5.1796159724892; Tue, 01 Dec 2026
 13:15:24 -0800 (PST)
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020125024.8550-1-ngocthang2710.1999@gmail.com> <b25c8d7bf9a0d0739ea12969633f1a21@paul-moore.com>
In-Reply-To: <b25c8d7bf9a0d0739ea12969633f1a21@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 16:15:12 -0500
X-Gm-Features: Aa3M54rXbWgJsvQoXN0ta7EcUcDCOrCCrU8dZCI-Qi7ux8nThwRO4WQnIniKUa8
Message-ID: <CAHC9VhRHq2UDt5oCTVnUaVfxnVFdLDzTYCng6huQoOLmgTcQSw@mail.gmail.com>
Subject: Re: [PATCH v2] audit: don't use the caller's root when it has no fs
To: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: audit@vger.kernel.org, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 4, 2026 at 3:07=E2=80=AFPM Paul Moore <paul@paul-moore.com> wro=
te:
> On Oct 20, 2026 sashiko-bot@kernel.org wrote:
> >
> > audit_log_d_path() calls d_path(), which resolves the path relative to
> > current->fs->root. do_exit() runs exit_fs() before exit_task_work(), so
> > a deferred __fput() runs with current->fs =3D=3D NULL and d_path() oops=
es:
> >
> >   ima_file_free() -> ima_update_xattr() -> ima_calc_file_hash()
> >     -> dentry_open() -> smack_file_open() -> smack_log()
> >     -> common_lsm_audit() -> audit_log_d_path() -> d_path()
> >     -> read_seqbegin(&current->fs->seq)
> >
> > Without an fs there is no root to be relative to, so log the absolute
> > path with d_absolute_path() instead.
> >
> > Reported-by: syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=3D975ace299d6ba2eb1cea
> > Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
> > Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
> > ---
> > Changes in v2 (Al Viro's review of v1, which patched d_path() itself):
> > - d_path() is meant to be relative to the caller's root, which is
> >   meaningless here, so leave it alone and fix the caller instead.
> > - audit_log_d_path() uses d_absolute_path() when current->fs is NULL.
> >
> > Reproduced in QEMU (x86_64, KASAN, Smack+IMA+audit) with the syzbot C
> > reproducer: without the patch the first exiting child hits a null-ptr-d=
eref
> > in d_path(); with it the reproducer runs to completion with no KASAN/Oo=
ps,
> > and the audit record still carries path=3D"...".
> >
> > Al, does this match what you had in mind? A final fput() in some unrela=
ted
> > task still logs a path relative to that task's root; this patch does no=
t
> > change that.
> >
> >  kernel/audit.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> >
> > diff --git a/kernel/audit.c b/kernel/audit.c
> > index 9412af9144bc..32085674d0be 100644
> > --- a/kernel/audit.c
> > +++ b/kernel/audit.c
> > @@ -2218,7 +2218,11 @@ void audit_log_d_path(struct audit_buffer *ab, c=
onst char *prefix,
> >               audit_log_format(ab, "\"<no_memory>\"");
> >               return;
> >       }
> > -     p =3D d_path(path, pathname, PATH_MAX+11);
> > +     /* No fs after exit_fs(), so there is no root to be relative to *=
/
> > +     if (current->fs)
> > +             p =3D d_path(path, pathname, PATH_MAX+11);
> > +     else
> > +             p =3D d_absolute_path(path, pathname, PATH_MAX+11);
> >       if (IS_ERR(p)) { /* Should never happen since we send PATH_MAX */
> >               /* FIXME: can we save some information here? */
> >               audit_log_format(ab, "\"<too_long>\"");
>
> See the sashiko feedback on this patch for more information, but since
> d_absolute_path() can now error for reasons other "too_long" we should
> probably change the error string to "<error>" or similar.

I just now realized that my reply only went to the audit list, and you
may not have seen it as a result.  Are you able to send out an updated
patch?

As a FYI, here is the lore link to this thread which includes my reply
and sashiko's feedback.

https://lore.kernel.org/audit/20261020125024.8550-1-ngocthang2710.1999@gmai=
l.com

--=20
paul-moore.com
