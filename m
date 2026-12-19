Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722252;
	b=A9uYYYMkhqtHaP2AJG9r3HDrKFTgaxT1W4SwytJvs0KDsynSBjtlZxdEouZRsv9SqaWw
	 /OIgXKHoPjsXD7sU1rziXbFhTrUAGxwBbFTtkd+xMiCtLRfUydPbjUrCSC32N/jYS5gO5
	 vCbT30cUo/+AmYF6l70Wf1ZzJ3qE/4jTdUScKv2vsJZHJzXtOpodUQFauvmtKEZCGaA7U
	 tHtgwlZ8Xp97VC3shoFNu3UXolLzGZTMe+IwwbW2L2MdT+mezDFsKTotzABi4o3Y/C0/6
	 3xieSv+J72y//7JuuybQbqhx8K64AC0YkYaUBBig/gQeM/IMit11tkusS8lfHDt7nOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
	b=U1UyM9lhyRcPg6UxJO58A15n2FDpG7ezS5peDrkOH7CD30ASkHfkEuJEABf4Sq1RULqP
	 11VEZNwzfz2iI9keppdjIpZGF9j7OMG5pIllF3BK9IQff7xeM1Te/3gvZnDftRd4R2D9W
	 GWUYi9151ZR7NpMqrsNcdeGeOFATHHr14BHU79RM5p1ayv9Y5C8U125/enLAVlhZ1c3k7
	 GJt5yXLD6H/D75MuoMqA/TMJ9XGbteOjSqYGUBnjyDmEuFqAa4mF/zPXFJXzjxAwlUpEe
	 qPmIPzRGc0rGLYeOa8vOXy+LB4xQs0XYWmgCNXNwHO+IXqX/qS65y3fxbaXLO9voOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkCdK4CZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4A7606A6AD
	for <audit@vger.kernel.org>; Sat, 19 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4A7606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkCdK4CZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so31364475e9.3
        for <audit@vger.kernel.org>; Sat, 19 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797722247; x=1798327047; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=bkCdK4CZ2C48TbHgXd90Df9f+Qgof6138MKKFbYFGxeWPXBODkyTjFI/vj5135B5K7
         plEo+VheOwAwNlU2Pkivm60cJGs96AFZM8lKKW2Mx/nBxVjg4cAW0hEPKuTvfopk6Obi
         0sNm0P+ywbmS1RprZ2AiHG8uh2ZUgNQ2b2F84=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722247; x=1798327047;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=T6aMH8kE45NJyAUmcLTMLlDRjcgQ4ybC/6CjWq6bPDXIaDSYvcqHA7NJ3jerUtAPCH
         aKhrMouds8jFr+ti/guTqA5+m1ajrPMQ3ecD//FusnhB3f1iM9a3H58VBBJeAaRl4PJI
         OU+Q1UxoyF9mXuEChOf7tPtMe0srlJKpT3gCXHdY8+//RqUjJZQ6ibAB5R6EHONgc9nx
         13lkEIIqoBrTJi46/T5P+tJrtGFBzp12GKwxqna0xztcqXWLBqxLowJOQ6hkR4A3AQ31
         XMQXYlo8MB4+TLlbWHuavyY3627d1XYbEug9/P+GCKOQRdFlp3uFFBvANuvdvNK02vAe
         AnMQ==
X-Forwarded-Encrypted: i=1; AL+hErGamWBHkwurqpIvpFJRAHtNcwGWMkgkRqZ/QIGdFpo4cy9VOHFS7vlxN6JgR+eX6B6csk/yXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrvY6Epe+mQDFw0PDejeDQ/7hO2gL9htSrdjPBs16sl09YgN3X
	BKgKM5l4z0ruuvpEgjojtLtnFuxcqoz9v01e7p3LJJ4hcI/szJWJnLBwqouZowg15+k=
X-Gm-Gg: AZFdTZc2/s6+9fRxvjkAXNsXmK5ZCiQy0o8adMbghIbPzLvS/estLVF0Aid0VSUJAL7
	t5+oiWuQfyIGNBuQM5J/PQTFONqzVyTIDj7sjv0Wq7gMufcfl6K6mrK65TlNxMjfZSOJ0H0WRsO
	DoeDgph1AKCwwIDNr8HtkBEgOTF7QiXe7Otxuy1z+1S5laF03+vAPuINg+vFqPx0nT8TscybR3L
	tZ0UINglKRLELDgKkWsPuoJxIkfXjxGbIHfwHFkhHIxv1zhH0vge6Dz95TUSbgsNPkhuanvG1yr
	VD5VdUZYItV3/C3mmH0SBBXxxSKU7zcKEsaU9GJEpc0Y+iYp9+6xSaYLkw8xytzv4z0rF/Ixc+F
	Hzc9zzOOV1duI3JsJ/bOQyU9dAQ96DYxpAwhNC0DF8k5WGQd75306XzpKdW8vVHypQ0/F2CEma6
	ZVblXnAthWQS5yQ6s/orDbZdoiDtFkmYZUQNERWCPGeMJFxBkNdVBNGkamXtt8+8MeXmorrkUe5
	5gi5gbA2m0wHbWlLLGoAYXXgfCrU7AhvocSqWmjPtQZJn1ifxs5NU7t9Kfi5AuDj5iFM3QKA/a3
	9JBL4oQ1Nt59DDI/C6+oHEo9gmHkC9Ta76eX8+x5MyN+a4oiI7FnpdvFVwiuQmWR1cd3RyhY5wo
	UqQ8oKpr4LDL9c4wO24kYpqjfiEVgl6vVAChGWHXgXpApQkA3GZhkrhxfzCHYzZtpUZADUy8IxY
	UA9vG7KiyICi6EoxPUZ6gAzn3klrS6FMgWe9Cf0s7+qrAbgMsGt+71Wbv/9PiB+qznmyLpkoeM7
	Ej+pio4OM3kVtWDSBHF+IPwGITcNJ9VqiLH
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr46763225e9.26.1797722246515;
        Sat, 19 Dec 2026 15:17:26 -0800 (PST)
Received: from localhost (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm4631665f8f.21.2026.12.19.15.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:25 -0800 (PST)
Date: Sat, 19 Dec 2026 23:17:21 +0000
From: Chris Down <chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
 audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
 Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH] mm: unify get_cmdline() and /proc/pid/cmdline
In-Reply-To: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
References: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
Message-ID: <aycQgWsj1dBVaqoo@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Please ignore this one. I've just moved to gmi [0] as my send agent in Mutt
and it seems that it for whatever reason ends up inserting random line
breaks into the patch for no reason whatsoever... great!

I'm going back to SMTP for now and will resend.

Sorry for the noise.

[0]: https://github.com/gauteh/lieer
