Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796085722;
	b=u5iRpkjVBVfWmt7k9TEss2NVKKo3dtBVIAY/8yH0I22FRNhlMQ30UmcV4Kvg7at/zEXG
	 MtM+d5tS23l0UAMpGmOBvl0yDD30lyPgBm7hHoNQiUj3C9qY6EHrlTT0JAjUO1VSdD8cv
	 E2o++8r4raSCOcX/vJ0tHj1dz2+Md3tKyPK8gd8S5CmjGNe4yJV59rPLuzlttL8lfxY7N
	 2MgmMC/c/685wvVETvCVXXEPtbLzD+3wJ2ITETpTzw4L6lxeu9w/Wn2ydK6juYN2cwSQP
	 LOBt2UBvvASvkvHOFGnrVp+H5Wr5XBqQ9yMjf5J0dG7bqffGBenUFl0LE//xIh0YaQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
	b=jUepQh5zk2B2QLyWuO5dJnZu+m8QsrSMxaQD6h05eyWwBgiljxaKfjZUabPkvrIYjK39
	 RgHccNr+e6V4C4IwC2+AiJYpiO07N9xoS5rAA2Ep+lumho64OYAyV40oRh1UE5IStX94k
	 RCpvaWwWgtweZSgqjSoGQk5YdfDW+BsjfWz5D4HBM4fUltAoJWS+egaYpbEITrTabF438
	 qmiOFrA8r/OWhV/i1E0+U8MB521Z+BgMt8beMFN7ypbjFbPmVT6NCtiSfMx/qvkraDDKn
	 SpszTa0rMeItV7iGU39M6IJTKWXYUlZm8ys2smuelWRc7QMg0E6srC0EGcETpdPgrKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="GglvV/d0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531E9606A31A
	for <audit@vger.kernel.org>; Tue,  1 Dec 2026 00:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=GglvV/d0
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f020d0169eso55051085ad.0
        for <audit@vger.kernel.org>; Mon, 30 Nov 2026 16:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796085722; cv=none;
        d=google.com; s=arc-20260327;
        b=RQU5YEeYgr0mZe0BlsmGpUqeNLqNZd5Z6394YTCTt/u0cMp3P9St7sQBbyae6hDmUw
         F0XJPvW11o4u0nl/IP/ZG41ANjN8geseXQmkbMjBGP6k+QVx2bcBjlYRzUvdRO7yX4z6
         j+2aAD2elUiywMJ/rIJHJaqugLtfHBvjjd11D/jdCk1januiQIG7YYrUGyEoFRuJSreM
         9wQ9iiM8Pg+d02tENYhQa+/+M0O5Es9U7ep3k/+9JNuALPCtViKEhsegVh1nsQakK4Ik
         WrFgov0ZLWtLup6iKfVtkLKAWFN9BlkqrM9RbQB0yby0ye2Xptw/haxgcE4reepLbfot
         0kTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        fh=AFIVKr55pN6M84qkfP8uj+h2HA1Bzoy+xGKECAqONwA=;
        b=lgJPkvYt0U7rETb8jkm27rxgWNLBDp+KZ4wcJ8kGK96JkSOuNcUQnEkwaenQ+3Rkh2
         yOZEVUXgDy6NMDkMdlr+wNeTgkg87jr1MFpgI5XUFS12/5I3j3Y6sr8gTmYUN3n8Q121
         3nnqo9Bq48S6dbYXPodSjBtNgd8woSGwkJG7Y+CB7Osrz16+ZXraDaIc1duw0sC+56pP
         5YVfu4oqjmEaiFdm4WNKDV0x3CKN7lR3vcaYAxGDV3zMxUlO+aESrSJw9duwPEOWbdt1
         FrjWan4tYcOjiGcwJeQ+2k5VbuyjUfNn6rmJ3aj3w4/sKtHspgNK+ZnVcxtuZs7ZUC8W
         t3vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796085722; x=1796690522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        b=GglvV/d02x6bk9vDLj8/+y/CWKL4g+cpEqgIQqZuAPE2GjYBq05OFDth0NEsc1dRSX
         6lOr6MWUgyFhNK5qAlIrVsA+aVF/UL/IpFKHsgUhKDHgx2hRNSJl5Wmd4Q7w7YVYmMqg
         QHn63rkhrqYRIA4DZthCyd/Jx3tbYZDjnre3sQ0mULlJ29eb4UvocGcfpTHeWzip8JCd
         QBDLkElv3dhrtZAbOOMmWhBPm2O30mf8UDEcNAVBn6CyAv1SzcxHR0edONkKebnBEvSb
         iy6/kUWB/J32nkWsgRNNJJVpGFPPEqGTkJ3DAXhRA1VEGPRrkpBW0M7tX8Xn4I+8BDeC
         P3vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085722; x=1796690522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEh/yFxqcIFQPklN+U4zn9xz+QZO1s4KJ2jipYMWnAI=;
        b=QAz78jzb2xaJ+L0OyCCsGWacoGmRtPZi+hOb0l/SyGhKuTIKo0i9X7ntuFJT/KQ5eS
         kL27KpLOH0tR0NNMSAW3Pyx1cDsB9YEFVUylYWR6q4uY+v8Y3ooxzTfhKZwLfywPXnY9
         5UQO5Bw7yT8UdfxL0UY46jyU4k1YQ+aOKrZT/HYPTjA4KoegZKA4nHXVb7PmYmflHZPa
         +X7UlPXPmdoBys3/qYVLeU1BArsURvA9cWECyU8FXQdKKvIzBUxUEvYS/qCE3jwMWwwy
         tWl4YbHKe9dd+6wrdxQHqWk6AnhsXoudOu+0UtgsQjAqOwkwF/njRXBKsMqs5ylM4gJk
         2IKg==
X-Forwarded-Encrypted: i=1; AL+hErEWi9mtMxT80fgMUdTijvOE/pAEL3p60yQwbJOMep5IwNeb7P+i2Nh/197hMQG0hbPwNm0DXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8vYe2vWlg5aehS8B4o90yrjdZ3B7R/+8uDRv68Cu/i2xHnkGVR
	IP9qoiqnSFqlJKn2b9pAgLpDdo9QZVujPTyGS0aqrP0M0Y/8I6U+NEEkj4nXhX2IfsXyFHBP4Ov
	wq1NorURGFv7ORE0dSKoM1V+AdqL8djH6Py/ZeOY9
X-Gm-Gg: AZFdTZdupvjvunZXKn0m5U50o3zRqxsmjJu08btpz/HPUlVQACfso7HtMkypJ2L5lUV
	9FesdOz1Bl4ru4dqbJYang3ObWmLZTEDYExLlBb8tc5zt0KmOBjNEv9mlu0Kn3CvDEfCfxgJbr9
	xhQgMe4fEJaiCim0YCHPtj3YOkaEEMc7tOclaOfW4UMt9Gvc37nMMASP+Tv70eH1ekFApwawtID
	eSiwB9K30xvKGV8URtLUSAGgtWfopOP9li/qEi6bDEgfFcahWDUjHlJf9FDV2K7oAb349Bq+B5m
	AtRKOhMI+gJlvUvEsEmVzOuDlvalCDgNrE0v/XSYHRFbXyU+8QBOQ+xxOkLSamiX5W0Bunq/7vj
	u7flDBGPQxfAlxex/NiY0O6y6gSc367gRsisHc7UyNs6XaRAl0E+gKlf9/qgR0y/NxC5r
X-Received: by 2002:a17:903:19e7:b0:2ef:e044:290c with SMTP id
 d9443c01a7336-2f03f1a1bd7mr364034095ad.25.1796085721666; Mon, 30 Nov 2026
 16:42:01 -0800 (PST)
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110122939.45373-1-jiangjiehua1@huawei.com>
 <avMXzjF9hIcTVc9c@chamomile> <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
In-Reply-To: <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 19:41:48 -0500
X-Gm-Features: Aa3M54q-6ZZlJzCLGZWUa15PxgNO-n8FphAktwOkP_NJk9_uWD0oVLMIudXDNig
Message-ID: <CAHC9VhTQZ9iK1xSEzbT=8eOKDWhL8nw=i2tfLBXqvHgOGuTqtQ@mail.gmail.com>
Subject: Re: [PATCH] audit: fix incomplete NETFILTER_PKT records and return void
To: "jiangjiehua (A)" <jiangjiehua1@huawei.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Paris <eparis@redhat.com>, 
	Ricardo Robaina <rrobaina@redhat.com>, Florian Westphal <fw@strlen.de>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, zhangchangzhong@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 8:35=E2=80=AFAM jiangjiehua (A) <jiangjiehua1@huawe=
i.com> wrote:
>
> Separately, I changed the unknown protocol placeholder from "?" to "-1"
> because ausearch parses proto=3D? as proto=3Dip (strtoul("?") returns 0, =
and
> protocol 0 is "ip").

We should keep the kernel as-is with respect to "proto=3D?" when the
kernel is not able to determine the transport/upper-level protocol as
that is audit convention.  From your description, I would suggest that
the ausearch behavior is a userspace bug; have you tried reporting it
to the audit userspace mailing list?

https://lists.linux-audit.osci.io/archives/list/linux-audit@lists.linux-aud=
it.osci.io

--=20
paul-moore.com
