Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545260;
	b=mH/sCy5U810zRhrt0qrSwK1DO+iuKsIP9fR8R3mumeendwqWNVQp3O/GHQSq5bn+NJfg
	 3vK0k6pJ5eIJnZHx479LkL+fWljjjFdP6CNl81FQUqbHKZ3J3sJi/JVH8SJLAlPev44Mv
	 j8pFza44JHYTucd2omN3pLWxkMyELZN4C7cUhp65aeMjCP9lwMUqS6fPSgOALZCRbJgBV
	 BzAJbB/1kfL9/q5c1oPiKfh94p2VcSfomSOGbg+oiztPhJdp6J/WHAupK7aZ0YVrTxiqx
	 +Yvta5jn5ANeLAWX8wnsY11CII+DhI9KEe6PTQYsTXXfxzdObFOjlGI70OTfXLrtQMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
	b=OpKqrg7avPiUtQ488/NWQZqjn5GWVAnt0V47KX8m6U5asLhGFKg9Dox0RFMFp8urxY17
	 MhtH5nzXjFWmEDDdqr9/72eGWLSJpRNM9wuDXac/NP6sfNejKafVZ+k7nr4Mqp/+xEHJD
	 gpxL9RHIMVNBdQG9YwjxypRrwNfwk/RvJNg8IoAwe2ek2DxzSabdA2GaZtAtHjbw2LnEY
	 ygsDiDM4hHOGmQY0UPuUpNW3Nblr310bkQo2oUGPOV+miTlQk2VjG/lhLo/FaUBtesv5f
	 9RQCL+GYgUPsTKbSpCe9sMVs0Y6r7R/lDbbDDrBFA3Wi5idyw/GsXsQ9IEtjUVls+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CBXqMsh7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE09606A31F
	for <audit@vger.kernel.org>; Tue, 29 Dec 2026 11:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CBXqMsh7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so57494165e9.1
        for <audit@vger.kernel.org>; Tue, 29 Dec 2026 03:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798545259; x=1799150059; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
        b=CBXqMsh7fVDpZUO6JL/ScQq5BLvoMOYef6NMk/nI7Y+LIb9p15etp1iPTIc2d/HaCP
         AUpCEdOGlWpXvUCre6hz3stpjUHlHTHdXLzrTUskz7fIuUE4CgNKzvUWiZ2Twl7GzoUW
         dcP0xW380yzxv9tg0L2qtSXRRK82bWPaH+lLw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545259; x=1799150059;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYrUjOa1jr2+5idd8IdT2zfHuiikgD7GSZiV3WEpdus=;
        b=YuSWpyCwS9bvtnuYe/RGOHz2hg5lPKJuLeOshGnZUknuU5cPk7apAM4vCxancCbgWX
         YxUjQYUHxkLoDhoegW8nqX0x5n9WPguvZGBU4aNYh7vWBZFgLnjf6g/2QbzUi2JoCOhB
         mLj1yGZvMKre//KC05kA4rP6QDKq0sx9uCEIocoRuOyCnrNh6W86OEQp9xDgO0oskEPD
         tyWEJz3Heg607cdqPWzbOATxiXz6++B1m+RSe+m3xNvaGp6Y/RELIgIspG3/qJE1loq1
         eXSIvaUAb1mfyJZJNp0T7cFhDb2iK6UrOKBdGJ0BhV3nq+QHd/jbprcLGau+MFzP2nec
         nLZA==
X-Forwarded-Encrypted: i=1; AL+hErHHiHyfr95/eVFEqJAbWVGDDT9TiVZQkIFYM2k29gcdNRm3OfIEDCF9qyvjPLT5RmQca+hmJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBivSfeObiPPdEMk95TCeVWzADs2juCh8u2jvwGsM2RVdNAqyJ
	RiiVREngp6geCM4L/O9WM1Yi5MvvP4Vuq2wNijq4arBT4EY0T8rid/uxBeiPvkp6AUY=
X-Gm-Gg: AZFdTZe7bLPFcRNqwoUlI22huTOtcimTMenxz2avH1JZMaHkteqtYXvbFrUQAWAyHnh
	QWUEsNhYQfC/etQSiKZRh+MBb+Ba7GWRFYFUMw99hL8CFL8wKUsBAtX645J9AZtByDQ5kQmY6wx
	cTeX1UCcQp3/mQ0z7Yog4sUlbKdYMoMXqhCPnCuNPbhKXKlmWQ2n7FzYhXXVp//tbPhvifxf4FQ
	dP2YpUmAVvY3kg6dYAVm3CgfA06b6HTEU3kaeyRt3MtL2seNeR1b3UPs87QdfikYR9xWTOaW7Gy
	8kamQ9lk70ddw9CerOK3BUPQTU4GDpckZGyjTfkCIzU3PKGSusIfmZ7pbLL3r+TO7d0JvI6/iKK
	ET4glzti2Pr+mDFXCzdqSsURBxv/N0mBGnZFfW3ectY1Khi39ZH9drQM1QtZnQW58ohrz7wuzK3
	In6Z81nXlXIVvvHYY8bZ6fxBt/VZo49HYo4WwHp2aoWHWqAAyPPnTH8wOaeoNmUe6Mu6SgVdUqA
	EFFetMTL2RguqmLpIXhB39LQLToD+fPlZETbCr2D7uLMqmdIA0ub4JvCQSqHs3/UpamIGFkin+X
	xhHxYS+D/hKVXWL+5NKx11sMdWkN+UG03a9GCJITHZQ6Pkqybvb5aRlbD4Yy9RHGyvTkzsrI5/m
	alkAoQUBxuqYeVpDmy6zuZTEWxD0qM30ortBtIB2t0RbdWBVIFf2IqucJ91A8cjT/5MWpLyMuml
	xdMfy6AW64nc47VS9H2jx3ZmkXxQexZKksE8V8RFlSgZsxRQg82z9pX25qzYjrinyknHPIWgYk9
	Y966VxDDg==
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr369817655e9.26.1798545258386;
        Tue, 29 Dec 2026 03:54:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm778391155e9.5.2026.12.29.03.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:54:17 -0800 (PST)
Date: Tue, 29 Dec 2026 11:54:10 +0000
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: sashiko-reviews@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <azOfYkHCSYYqv553@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
 <sashiko-outbox-282070@kernel.org>
 <aymEXRYTH6ON-ZuA@chrisdown.name>
 <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrew,

Andrew Morton writes:
>Minor, but easily avoidable?

Oh yes, I missed that part of the Sashiko report. Would you mind folding
that in?

Thanks!

Chris
