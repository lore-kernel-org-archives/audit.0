Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795931500;
	b=orUsM4S5+Jd6qsbHf2yyKgpFj8kKIWQupXWRgX3gaFn39rc1V7aGLGViZGZ9xZG1FCdG
	 9iZMbnJEWb9dgv/8JpidTwvjtstlDPpi2itjnRvKWsQ3fL4lwEXeQA/NpUtSmVrem07qG
	 7BASxmyKXNta6gfRlo/6b1vGPK6ixtpvzXQj4wYv/9vavnhSoW8a1XUY9mO1xfEaepTVP
	 rS4TiopN1wgLiTa9AZNBsDzSATxVRm39wWbqLFfbLVjDi09iQY0Vqn34FAJNnY4qiuhpJ
	 aZkjoWw+6qkRaMmL7Mn6QL6ed0kFIdk/rzWd93G10WH81uqGNH1yhj0CQWyMP8OFEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
	b=hry8sjWAmZRRYZgoAqao4oR+ddFnjhbIGZiJYg6aAzyPcSZNF5BS8hOBtBuQGU9sHHq1
	 S5KH3hy7Cy18UT+Fr+8ALVy1w0PeCMFpMeNCHllTjuj1DXMId6jde4ZLMdekb8fACDihZ
	 ZVB6PA3s+6lQTw1rouQsqt53IYkNJlF1PSmDV5AXB465kyoePRrm4ptRqu8kTLbuYrbpE
	 HqjqPAzNW8BL9dKTKAixtX18gHvWjxeinE8EgEc4o11LoNpnx+GwkUBXnQ+ObWUoPMJgX
	 us5bBMEVMSHLYFGpXPZqG1mDjBL0hsLrRWMwUrqr6iHx74gR2pUV+M5CYGLKl+2ZKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ljnxOdMp;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097F7606A325
	for <audit@vger.kernel.org>; Sun, 29 Nov 2026 05:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ljnxOdMp
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-675617e81f9so10708655d50.3
        for <audit@vger.kernel.org>; Sat, 28 Nov 2026 21:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931499; x=1796536299; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
        b=ljnxOdMpgkj/FTwEgBUBZZ0mLiBPDgBvUiWjvB2F6C9oetaCPGYD9DzM+IP7KFhwnU
         tfWMdJLjP3luqwE4qnuQosEmj61uekOGmSPlIYTzAGiEbCg7egcHhGlbPhlhTbIC9rLb
         cYLZTc1TqgnPrGvq6tqm/MbNJupqx4J44p0xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931499; x=1796536299;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
        b=iR6trBMIF4XfN0sS6DZvqJKLs3W2ufl4GIwPv3lL0KHhr1crHoy7QfF3lyC9LuEZHH
         FewE0Pp5/T+DKKMYMO0Bqtbwq9V6MztTLZEkEr5p4tI+wlQobH9g1qMym0yQadg817JU
         YIipqL6fyvt+41/+PMSU2wea1kvQ6uIBSQ/xTrAbgZ6cEUZX24ShQEqCZE8DnYpqd8W4
         iceKy0SAqd87Kk1PCO7y2dvNrlCjTGKK+9l+iPJZL2cm+QJMdwTRE6ltmadapsuZpSAE
         ZQQZujlCx32DjP/Mq8JLIsw3+XJ9/1hvafCr7Be5vaUqu7GdLC2qd2TvND+czm8QeUN0
         AokQ==
X-Forwarded-Encrypted: i=1; AL+hErGnyrdoxii7pQm/iiZECYnxti+muSKAI9R/bsjON/KNHylWRGQnd/97qxVzuAaqkc9rTXitYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+RIvkzJ9VApObUspPdlX9DYIaMElBdp8CgilV//I6p5IQzTJ/h
	dEFQKt2ryUGSFW0MlAK/yfR9hv6Xhb6tflNWNJeZJXI8Hx94gi1p50STNumtwNpBMDQ=
X-Gm-Gg: AZFdTZcY/j9GDcMqOyTUTPVFCJOcl26fhi5rljZnovhnDKOCsZ86d8n2qbqoFHqZ0gc
	ilOIMnwhUNXwNvaJTSK3td8HqSOF8sbHQZaeei8s483jOYcWrAwtS/oLOhzZD9JHfVLF9ENQCuU
	asFYJOvrUWtPs3tVcdUSOGvqKjlmyLDobQAbW1e99VKcJPXu0AwTxa16J+ZUQRiXqaixqxu/DAc
	KCXOV4XjI41+UKUo4QAJ8rBWd9vbsPrCK1G8K82MXSCu5OHC9rZHQsaym46HsVrIN/2ZffxznQ/
	f8V/RZ6Qxhc1sobFvNRl4nUaaCpEMQ5/7NHh9OMIOpOXNtsJuZ9guksF3uMWLUyhLvdMKmqYZoF
	EMEidIqEZgzvUMeyt7OTyPnkBF9kHt64VRee+/3AhOUDQl/K5JpHnVEXzCRPYbRZrToXmx5Lskg
	LFuTU75fk6fzcSu+n0exFlblbmaCn888Z0s8wDREh+/bhTZ95h/dVX405MBUSpTtkkP+UZKG9xF
	uTHkD8gsmfX6MM6u1Am8LykGkWfRDrj1FBhHOIf0fjnbUKc83My04jNkscm0Bwd991sW3cyMc9U
	UVR+Cm6GIkAR5CDVqNaixnlFrsQqdulvOyHLLgOQ3g6J9E2on0IL8ZEbyNhv8miv1U1JsyMxWnJ
	bK6/0S0gR47n0bWIqFxpd8yydIcpQXM0EQLiM2rJU3M0omyiGaomRiJQp0W7Dm20Mzmpe79lMbz
	iQq6lufHgz/gZGcFUlsX6lLiEDspxquDYggU+CZS55cUNdGPtiIob+SIsYkwHibf+KDIRfUSorv
	hN9jxXMEt4mOhdYa8umy04=
X-Received: by 2002:a05:690c:b11:b0:8b4:c9bc:e129 with SMTP id 00721157ae682-8b5204e7a1cmr141959387b3.49.1795931499239;
        Sat, 28 Nov 2026 21:51:39 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b085bsm115595577b3.16.2026.11.28.21.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:37 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:36 -0800
Message-ID: <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
In-Reply-To: <cover.1795891579.git.chris@chrisdown.name>
References: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] mm/util: drop FOLL_FORCE from get_cmdline()
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

get_cmdline() passes FOLL_FORCE, so it reads a task's arguments even
after the task has made them unreadable with mprotect(PROT_NONE).

It has done that from the start, because access_process_vm() used to
imply force, and commit f307ab6dcea0 ("mm: replace access_process_vm()
write parameter with gup_flags") only made that explicit. Right after
that, commit 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it again for /proc/pid/cmdline and
/proc/pid/environ, but get_cmdline() was missed.

None of the callers of get_cmdline() are debuggers, and there is no
reason for audit or Yama to see arguments that the task itself can't
read. Let's drop FOLL_FORCE, which leaves get_cmdline() with the same
flags as /proc/pid/cmdline.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index c250aa088046..8073af6708fb 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,8 +1048,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len,
-				FOLL_FORCE | FOLL_ANON);
+	res = access_process_vm(task, arg_start, buffer, len, FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,8 +1063,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 			if (len > buflen - res)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
-						 buffer+res, len,
-						 FOLL_FORCE | FOLL_ANON);
+						 buffer + res, len, FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1

