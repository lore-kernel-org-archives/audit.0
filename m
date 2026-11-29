Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795931495;
	b=iA9rvMLJPffQYsFi7Hcf2LUd9ZqiJtV6HktKrr0sTtNOUAcVuTiwc6OKhMe++HXv3q8x
	 fDgW0h84zGu8WyssiyI033ILRHv45r6ubdHR5p5t3xzfIyFOiI73vTCvcP7vbWkrE2boG
	 OHIb5nnx796jZJr+U6vD1Iqr6SboPIC2UFNYXQ9FELWHkpbySF52zg7EO5//WYCK+tbko
	 FkG50S4vO13uJdEsBVqSKTgPo2U837qq2t+pka3IRxlPN20UEy08N2aUf8HEDPGiEUxwJ
	 Z8sGoFAG48QYuLPknbHFki6N4wGV8bcjh1U7tanXxXWDJQIvdVJzPJiCYA/Cl6m4jEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
	b=EerxWZXgdlx/bdCjnumGEXnb3CR+x1jsUp01KMzynmbBD/A2kM8oP7q0DSpjNtAX5DOC
	 jKKDlJVuAPZ4ifgQ336nH6FRI46BcOjptEarI4Oaz/vk3K44moc5gATrnGpyFdCkiBQcE
	 jj+bL4icKrR9MehBSkrmaUie8fJmmXXAFVcbsAveQjX4D/12DVRNNzc0x9a64VUg0J8FE
	 5DmvKSChIHYXryuWtqc5qHucH4gEMYSglyv9DDIYtb6Q+9ZA+fvTRPSxmHsId8t7KMtYK
	 +vZIIH1lhnxRmQC4qrNSSmkuzXc7m3oHWYvRMqTs6AdGg0lgpTRG+1SUwgZK9oyXMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y+JZ3cre;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C91606A31C
	for <audit@vger.kernel.org>; Sun, 29 Nov 2026 05:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C91606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y+JZ3cre
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b51389f58cso100460077b3.3
        for <audit@vger.kernel.org>; Sat, 28 Nov 2026 21:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931494; x=1796536294; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
        b=Y+JZ3creVpd6St42LdWw6PYY1ApFHVDl/XyEyM+Yu9Xdurx1kXXg4/OC2OjHHRxMQq
         lCkpVenJn00k2ePrHFmXcRXsGGS5kvop6kBnvm0+YIHMXVAEs95EuI57mRHyVQolVy3s
         kyBX5YlWU7ugScCBhuU5RF+STW2/re9xwDp80=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931494; x=1796536294;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
        b=s541HC1H1InxEYhPGFQ3v28YLXf3ly2QdMfSwgsx5uQNh5BRREYODg41SQNLCudpoL
         +9gRDUm49mJwpGKNzT6U5OMDz9PXyEVyRJh7EetObHtx092WulVckmHJEZl6+usAzO8n
         bPUP3FBsBin3xefaN6kM+XmIIyt7zdtgUNOcze+feQRA9AVlXpdfdEpd66yMDVKRufPf
         7RR58M5PE8b7nM8KSFHxySxSqy9YABxehdc+ajBVnI4urg2TqkNh0e/BrX2heWr5I2Sp
         0pqvJZ/mAWau7TkqNknHKZwfwzoO0pOLrkyDOOdGGJKdIN0XAmB8vSvuqsFpRyFnAsHP
         XCnA==
X-Forwarded-Encrypted: i=1; AL+hErGWBfP7gMbxS3qhY3+tbHHD9kmHkf7nan31j39DGSdDuneFtEnZp1VSJie/2dOJtoQO7aXjvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z98w8zBEWy3lCsQRO9cLVPPx/l6Cs3BmIwgiMVAYnYuUSasASOk
	0yUjKA5TcuN1yZH8bykVU9DZRagxyP91EddsOvgL4VFeMIQFCMqWHwfChdnpkI5e630=
X-Gm-Gg: AZFdTZdmBRcNzKU9fcDIs4kQfGxSxDI/mVSrnVUYvnJ0dx3NRLXmMv2KRnzj34kpDFX
	NQ0VAH9WihjulRCENvGwlRuHYwLFmD5UQH3sHj3g67+R5YE/Ljk9UGHHdmCHrBvK5RyVr4UbZ7j
	OBBNn2TAxFWvL7akBM5piTtFELrYS0pT7GnNV/Bfp5MK1xy/O4enQKbVEBU3sUS9dgalEvezxwn
	Qk12NKLgsub4PxP4kcwBU744cnoJ1LCJ5N8n57Ix7Y5dw3VfSHVj9wH4M6T0tlT1IgtFUucvJZT
	7y55Zgv82yXvfdILp/LKHmd0YxSDUNX2C5T60ik3mf9I/jPy9MzLShxSG6DigLFGOAr0GrM5XHb
	VCO1+Oz86MgKQ4CKf4ROpyAtZR2VXuXDPg+VgyIRS9XMc3SXLhjpRKkqyjPUu5ZdqvjrDAWDz0u
	+5TdGfgfzmX1GgSE/H+5KO+mvldz5//Edwy5VB4j/Cpe89St2PWQr9y29IUveSu/uCBoT3MLk1e
	umXFzYjRvTJgNRp//LgRncwE+/uoIYsHGxKXJCei9qgDVQHmB1VB53rvCPROVHPvdyrYDuveUHR
	QwL4LHQwPMNx+sgc5puUAvUSSJFgPZirZ0wA3KyUQIH2pGUymzVx5hVVPTlcUcYn+qA/qvj6YF6
	SIyJhLS6iDW4Fc2b2L/srXuuENlCoUkuwhetUu4XIn1j5i6pxeSoY3Q6kE339Hyw2U0Z8nsp0Tt
	EimYPfj5rfpHKAu60mG4gwZS5UGUjo7PLcmNtYW5oLHafAfpRuDodyHjbqvAW0LwdJz3frt6hcW
	4IAToXDfsWUDUVwPmp/CT8=
X-Received: by 2002:a05:690c:3685:b0:8b0:ee4a:326c with SMTP id 00721157ae682-8b520533a1fmr105325437b3.111.1795931494318;
        Sat, 28 Nov 2026 21:51:34 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df335b3aesm13422269d50.12.2026.11.28.21.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:32 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:29 -0800
Message-ID: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm/util: use FOLL_ANON in get_cmdline() like
	/proc/pid/cmdline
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

get_cmdline() reads a task's arguments for audit's proctitle record,
Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
messages. Unlike /proc/pid/cmdline, which has only read anonymous
memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
from file-backed areas"), it still reads whatever the task has mapped
at arg_start. That includes a file on a FUSE filesystem whose server
can take as long as it likes to answer, and some of those readers are
other tasks, or msm's hang recovery with gpu->lock held.

Patch 1 passes FOLL_ANON, so get_cmdline() reads the same memory as
/proc. This is the one for stable.

Patch 2 drops FOLL_FORCE, which get_cmdline() only has because it was
missed when 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it from /proc.

For device mappings, patch 1 relies on "mm: do not call vm_ops->access
with FOLL_ANON" from David's vm_ops->access series [1], but it doesn't
need it to apply or build.

[1] https://lore.kernel.org/r/20261122-access_shite-v2-1-808d8d2aa700@kernel.org

Chris Down (2):
  mm/util: don't let get_cmdline() stall on file-backed arguments
  mm/util: drop FOLL_FORCE from get_cmdline()

 mm/util.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)


base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
-- 
2.56.1

