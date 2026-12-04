Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350690;
	b=ocr7XoE9ECBl66k4/8Serc5NAyRAqzrM3H/6vqoHPhfgXePpZvjf7PNxVTDsAv+1SFAM
	 2a7G6H5zl1ypkiYnNh+e6RWQApoSoO1JHPayDU76d5Xb2cceN1WVdPoV3mdc+LW3U05z6
	 ZZrwGrxo7tmTzqM2hjMJAQCC7ia2iMm5/mmPB/BmcD8yr8v9T3X/e37v8oiGAUNHgvc1x
	 aHF3w99WhWNpPj6HRPjj0zFNUY6h+frcTsarGzFH5NmQ1i8N/cgw+xHf4745Xi7DjPCRJ
	 AeCN6UXTt3pXHYzSwyV2X2s+K2CKG/g206cXQdhy8CsrQIK4G2YST7JQObtOiHrZ7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
	b=vo4zfFU4tg2BSPl+clH7oovUurFzu8s1lsHbod/AbwhyXQBU3XRq34SBKnBhM49QiqeN
	 kxWEcc+wSzBTQlqq6eZojhKKlORqJt3RViCOmTm3wsVjAQHnPenAEDZuDjiXvrJPBF7Fh
	 ozbHNhcznPM2tqXrtdK31+byHTxzFGjZYA39NerQffgn2SSjW8KuVLzgHnDNJE1cixPn1
	 7CdjoNW20GsXbHq51QZbzhNtLyganCqeDpQGtEHn6AmIx3iT92dDJJlPMnwSXyCH4oqvw
	 Yzun4701Jg0z00xoRn3ZOmx/Dm8doSzKtkviFVKHGxT703V3qc/8Ykr+FfxCnAPStNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Al0d3nAt;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FD7606A698
	for <audit@vger.kernel.org>; Fri,  4 Dec 2026 02:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FD7606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Al0d3nAt
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b2d14968c9so4365507b3.0
        for <audit@vger.kernel.org>; Thu, 03 Dec 2026 18:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350689; x=1796955489; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
        b=Al0d3nAt1idai4Syeno8NT1UJ60j1z1xRKEDQLjIH2OpSl9lTs9GUNAtXtmY678eZq
         WjVtUk1otZiANONYynVRNzUFhAwtsxeJoPSK8yMldBJyDVjvcLMoRmUtbCGQVsezGt63
         YfQmjhw7RdoYOO3xnWTHUHBvwJDgIj65/k8P4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350689; x=1796955489;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
        b=XeoU4QXDSvxzZseapScv4PqpH9iT8YFbH4c9C1WbZsLEk9UD8FFFVJvYfebSnKUo7R
         foslz6+B5njyjP5AOSrj34SagBpdQ04MP8fNWerHM9Z3L+ZwtrlqIFILvaQe3fxBXR3N
         VyqFvsG6mPB55WigQDW4NNIuh2aC5KBxOoG4DvlVOx1wbly79bv17EnPhaEeShxDErXz
         fjpj4xdZm/CV05YgDBrfbN1wFzKZD4tQom0SXzAEq8Q/Qzn0hJTo96YYPPKlSxmUzRyh
         bTPMd54DfCgdo5Dl4hzBAB+pKe6OX4vPHkQFRFaEcPnblOD6gzv9DWp7mFYJQz8ikeuQ
         93iA==
X-Forwarded-Encrypted: i=1; AL+hErG7k/X6bDK4KuGU2v8ROEblYXYqQRTJANR5c2F8jMtqHYS0BSb2dZUvPmhuu3XqQRX/35WFjQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vSJpTeqG6XkdX9P2K6K9xmFZvGUybK5CbXoeXEIvXxfXS+KKq
	MYmXqAA+c6knqeJxeys++r/E/rFi1nr0KR3l9AUris1G/hQTC0xsHvhz+BmVfmKs4ig=
X-Gm-Gg: AZFdTZdVrMuyodPmXwvOSaTlJfp1Jq3rEKsqWPyf1Zci0ZjVusq1L5SYAmG3H978wVr
	mfELMqRID39iGkSRfkBPQzdz4z5MXfJ6/yghqINFPK+AuIzf4ShhcJhaXni+DgHo/jz6THygQEG
	74sFxhCU5nRYhdI7nJ96eMvJxR7kSirJhxqHEPoNxl/udrZuDmuK9Fs3iCnNdMKwofGnrgXTDzm
	MEkOu7iJas4gqVkpd1+AOANIcPhRCTZKgtOD5geDdahE0lbgA8Kvj9ijKxrpZb8Dcxk8e5mEmIK
	NX3DGNi2nKecGxOBnrraax21ELkA6ED10ASNeYqrB+5S+FIG4WVizyGhiRsYQwQc9xlehRm/s/f
	STz0inRIOcJ+1XE56w1ubz3Goi5XIHW660JvrVsiFE1GBMZQrCKOfZutmP48yLb8a4KRC2ihnKb
	08B7QWCW97eJ7LAN8b4OEgkNAphut1Sf8MSKAZ2fEA9nwwhksh+z4hZhOvJm0we3QOERyrWG63A
	hnCoUp/wKVHziZo3Tcpj4/N9lLjKy+VaOlM3UTkk453ZxJmHCaQbz5WD+feEMZRqn/q/UJovJz5
	xpm0N0H9Ok4AlC9/7UdVYT63re1tce9ISqUWbJmaFovzTa7G4Had2K+vgsh3nNlvOxZmVPSnKEU
	UcC1SoOd/1nEPxegHMX3x5UpbFWa196b7SYvZzvvTycgxMDcExmlgIufZ3SN1nAGHzm3xeE+uwA
	lnUvmrHEOEa1g057eSVF2DuTeNC3xM3e+QJi5yRPmW1Ez8B1TuB3/aG+S5OFK6SbfqgUx0iWtjg
	hm0mLHhTS9ilqdb6wEt/C+r
X-Received: by 2002:a05:690e:1445:b0:67d:a221:7c5f with SMTP id 956f58d0204a3-67f6eca521bmr331975d50.79.1796350689500;
        Thu, 03 Dec 2026 18:18:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm3733527b3.43.2026.12.03.18.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:08 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:06 -0800
Message-ID: <d860614379ba9acbda91f13da645ad97a10a2de5.1796349991.git.chris@chrisdown.name>
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] mm/util: drop FOLL_FORCE from get_cmdline()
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
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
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

