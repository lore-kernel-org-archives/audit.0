Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161719;
	b=wlqJL9nCOj+wNMzd6agSbV2eLDfuUskxhoWrgslHJpUz6rKRRV5ZvfRuWYHNYhCmajIw
	 y0djHZtG/gXGm+zxraIEOHD/M55iIJLSSH6bO5m0qBxxBgaThUQ3Rr5Su+kK5wAaXnAui
	 VV0QRxORjunfnynVGBeu4DfCChmCHwsA5KjBpR5WJ6lv4KM/mMV+e8Abx588kNRPHhES8
	 lEglrplmekCQ0RWOzycE8olsS7Q04jsqhjpTB6N7vhkibKzhCxiGFAKFaEg13WOPjTaMP
	 f0xnJHUhZvhd2+L1sHbj+yR7ZHWMPCWxd/Tml/6qV1rqsiobUvOPRdsy6xabrvmuY4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
	b=f+j0kS4Gm+pSPGcIvJE/oVf2MTFewxl+r7sIF8fH3PBXSu5Urg000p8a01M13X7QaBp7
	 5DtQIc0GLEB0ZJFjB/XVMx4NO1fYdqy+5JnppGI5XInAxHINroONrl0dwRZwc0A8osTRH
	 bxbxM+eBuHSlDJjuZ/LmupKyzjgKrBuDwA7kqPq1LFVrra7DDZ8auQp89YERrevm/Pb+n
	 onI5upRhIO2Ndpqv4C+yRQTx/cHV/ts2GMxvcpGIctp1GqBoZX8mwjw3SNq72Gc13o9AZ
	 l4CaUiIJLCJGpAflaUpaQSycjSXF8pYl9+BWOz3xpc922U0cABrrOn/J4vvDKp1MVSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=KISnPYMB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7EA606A320
	for <audit@vger.kernel.org>; Tue,  1 Dec 2026 21:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=KISnPYMB
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso63394115ad.3
        for <audit@vger.kernel.org>; Tue, 01 Dec 2026 13:48:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161719; cv=none;
        d=google.com; s=arc-20260327;
        b=h7pbGrkjAtNxR28pHiCngARP9Gzb2hao1gr6nYuwyIjCl8f5rQAqSFkqJRThTQY0ww
         s2JVlkDAo8mt0j4HZD93ak1KkeGpMaCgZAXtvRulhTgAxMN/k9bfoYFR9XrM9ateeLo1
         91lxx1pSwyebJPw44vvflzBBmYYorEzGb6aunX9d6zvCw3isjJP5UfJ/xsguwvzASxN+
         rqOKbmHDC3q+ygF1cM+EjeUpxdaGF+IVc4e/JZlZtU0RoJP0zMnMl/BBflom6Tl8ryKc
         wuy7DegwiLWkY2u5E9hLnrrh4tW90FFKEduh9jNJb7LQgUbtw/GJMnd374c9OOG8ACQo
         YHYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
        fh=pc55cM1acZWzgxMLZXSofoyKVy050K6Dur8e4xyx1Gw=;
        b=fx9YXvpsudj5Y/6g1WvsKb62fv94+FtoqjPZM7aH/PsZ42njndXmf4BupCgkMezlgz
         AdH5oI/uja8nDlp2ZKpbi6SUF8jImQs0Jfak7O5WTfHnC0AA3K+01V0ZHwNZ8tA9M/rr
         x+b2scl4Y4xvLBZ2toB25IfNTaVDk3r6EyZVYMYYMgpMB4tKFJD7XCUpUmFI9v0ojqsU
         2A3oJvKMv47bPaALnnGkVoDv3eLqOj2hUsZYAgqPbAIJQMt5IyPkrKrj/GvEeqTR9AC2
         QER0to7ewBQyvxK0oh/aIhAts+Iw3jNCbVFONHTtSr0BThb72EYkbLI5Kq4FkYhxMb8b
         TN8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796161719; x=1796766519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
        b=KISnPYMBmm7+fa1o003hOLL8B+VWCshqWZJBog3r/f96u6zYv+0VBZfXFfomZjxuwd
         LiWlbM6ZUHmUAqSXstDXvPH4ylod0qU5RzWYcIldxdkaJuNIai9bSpqewp5iBL+BVEy1
         7muDLof6lvc5am+1hDgkXbfMJdSHQKcOuEqKEi223Dbx9awz/6yt5rE8fz+prwk8xkRS
         f10EUq9R8ARaUmGqBul3iXscyLInsqh+G0xB0bEzX/duLvBTKTzjy8CywIdULTzMVCFT
         H0cH58RogKrRRws7aEK7W6/LjZ940EQU9PnDYLfWtZuBnnnzfWXFLgYeKtISh7SrSGXa
         vLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161719; x=1796766519;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJMHHue47pxEExihNOTeO7VT8j2qBgYtUlD85ZCDdv0=;
        b=tCAtI7QbEITZ0V/OiSH7oFIY/jDmOWLxM+97hjgD1x/t5XrXhFTTShn8O7ousBg5gY
         gGqhpsX/ryhehDmbOCLZOWMxmpadYZvDn3dja0JV+Kl4sT/lMWwf8r6nFUyjFW7aqSd0
         XIGyzTHvHTqIhSBUKy7GxuLQXf9Afxab48xSjpQrzbsta+4Rlf2KUOOxfwg+qwWXapzr
         Q7dfmVO79ZEmgtHAkyyU48lBlIb2LsQW3N7u3+dNeZD4J4rnj1iULQ8srOXvdOEXIeZd
         BAcst3eqxZmV+PWaHAeL0m/Wzc8IN17mKIDcKQRLj6boE7WNrcuemP28H71R+m1bzprL
         3K2w==
X-Forwarded-Encrypted: i=1; AL+hErHzi9rHZ+9jNDY+dV8L8Rcr/r2B0RINQrgTyyfwisSzWkheCVclGhAEKu/Rg/5tgDOthzdFAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/PO5oH7AIF4UJk2PCc7KesGFEPiQCYM2X6xJ9msT3XgbjaT/U0
	jqgm8CqIwLnm6RZd0QZGhvXHfbswnJKeBzjZ/T/o+HDHF7amMlFrt7/u4NLvmi8d0GuXKH2z0ha
	z8ZSUMTpPwsEGFLIYShwfJ58bG24r/i22vYHla9C2ZSZGINljUrP6EtmI
X-Gm-Gg: AZFdTZdw5M7GoMRfieF+ng20kjlHXI1jloyewl/XiGe5w8A4CgDGI+lMTtWW7UNx7nS
	akGBcf5XT6CZqkQehDI/Z4i4eKtbFH+Yln5yzgQDqPR79oTX5f37nEx2EzaYCFbo5E638cyPERv
	mII0Yiqky8vvKyzx0gRbMym0ErvrXrhKh/jWWLrMY9yWXK1ogKLJlUn8iC1SK+XhI2nS3fDxEyc
	zQJONCg0KClUhnCyA6c2zVS4ktlIvykyQFZX0LfDE/fpJETnDtZWvENOM69Rul7T0/LLovHahcd
	uvEa4S23YJtLxXlTPb63anwcVYd0jfK+2ROZ3Qc7tssD27RcSVpIYvwyffgw3W/Y7CpXcZGtmaq
	96Rkz7/xgByBEN/OzK/hUADtgQQE6YG37TGd+WK31KlSGQKrQzHh0EmSfVrrr+/+YRN4ABa5XuK
	WL+cohMR24QbC9TQ==
X-Received: by 2002:a17:902:e847:b0:2ef:e28e:8f17 with SMTP id
 d9443c01a7336-2f03f1dfb9emr386212045ad.49.1796161718703; Tue, 01 Dec 2026
 13:48:38 -0800 (PST)
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261031211258.1626829-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <b446cedf8a7977337389f8cdc1e5acce@paul-moore.com> <341401a3fa5863542319566051bde1ea@oss.cyber.gouv.fr>
 <CAHC9VhQECaSwpjUgSoCgZAgEphEk2jKnZFESn4ivM6JAjrC7HQ@mail.gmail.com>
 <a9f7228c3ab1989bc1b26a0f4e686293@oss.cyber.gouv.fr> <20261128125650.3511329-1-maguicai@kylinos.cn>
In-Reply-To: <20261128125650.3511329-1-maguicai@kylinos.cn>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 16:48:25 -0500
X-Gm-Features: Aa3M54rn3CZwWPoUD2lMo4PO-PSZsM9i6RzViqaeL3qx7ZMpJKbFIt-PpeYVAsA
Message-ID: <CAHC9VhSgJ0QiP+Ab2KThgiCCXV0oUOkLHLB=6xim3JwakdWj-w@mail.gmail.com>
Subject: Re: [PATCH] audit: fix UAF in kauditd_send_queue()
To: Guicai Ma <maguicai@kylinos.cn>, =?UTF-8?B?SsOpcsOpbXkgSmVhbg==?= <jeremy.jean@oss.cyber.gouv.fr>
Cc: Bradley Morgan <brads@mainlining.org>, Eric Paris <eparis@redhat.com>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 7:57=E2=80=AFAM Guicai Ma <maguicai@kylinos.cn> wro=
te:
> On Tue, Nov 17, 2026 at 11:36:19AM +0100, J=C3=A9r=C3=A9my Jean wrote:
> >   retry:
> > -               /* grab an extra skb reference in case of error */
> > -               skb_get(skb);
> > -               rc =3D netlink_unicast(sk, skb, portid, 0);
> > +               /* clone the skb for retries in case of error */
> > +               skb_retry =3D skb_clone(skb, GFP_KERNEL);
> > +               if (skb_retry)
> > +                       rc =3D netlink_unicast(sk, skb, portid, 0);
> > +               else
> > +                       rc =3D -EAGAIN;
> >                  if (rc < 0) {
> > +                       if (!skb_retry) {
> > +                               /* No send was attempted, so return the
> > skb for a later pass. */
> > +                               skb_queue_head(queue, skb);
> > +                               rc =3D 0;
> > +                               break;
> > +                       }
> > +
> > +                       if (skb =3D=3D skb_tail)
> > +                               skb_tail =3D skb_retry;
> > +                       skb =3D skb_retry;
>
> Requeuing onto audit_queue on skb_clone() failure breaks the main queue
> path in kauditd_thread() ...

Yes, we don't want to do that; the other queues exist for a reason.

J=C3=A9r=C3=A9my, this (likely whitespace damaged) code snippet below is
completely untested, but this is what I was thinking when I sent that
pseudo-code earlier.  Feel free to steal it and see if it solves the
problem you identified :)

diff --git a/kernel/audit.c b/kernel/audit.c
index d0c2036bde75..0d8156a7ddf9 100644
--- a/kernel/audit.c
+++ b/kernel/audit.c
@@ -790,6 +790,7 @@ static int kauditd_send_queue(struct sock *sk, u32 port=
id,
 {
        int rc =3D 0;
        struct sk_buff *skb =3D NULL;
+       struct sk_buff *skb_retry;
        struct sk_buff *skb_tail;
        unsigned int failed =3D 0;

@@ -810,9 +811,12 @@ static int kauditd_send_queue(struct sock *sk, u32 por=
tid,
                }

 retry:
-               /* grab an extra skb reference in case of error */
-               skb_get(skb);
-               rc =3D netlink_unicast(sk, skb, portid, 0);
+               /* clone the skb for retries in case of error */
+               skb_retry =3D skb_clone(skb, GFP_KERNEL);
+               if (skb_retry)
+                       rc =3D netlink_unicast(sk, skb_retry, portid, 0);
+               else
+                       rc =3D -EAGAIN;
                if (rc < 0) {
                        /* send failed - try a few times unless fatal error=
 */
                        if (++failed >=3D retry_limit ||
@@ -827,7 +831,7 @@ static int kauditd_send_queue(struct sock *sk, u32 port=
id,
                        } else
                                goto retry;
                } else {
-                       /* skb sent - drop the extra reference and continue=
 */
+                       /* skb sent - consume the original and continue */
                        consume_skb(skb);
                        failed =3D 0;
                }

--=20
paul-moore.com
