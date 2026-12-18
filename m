Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571851;
	b=DLIN2X1zqlKRl3Y1upxy3MgqFN1HfR45crCFQZFz6sUQvq8NU8pQ4Up3wNMRW1T7+z2t
	 18cilYVpDppHzW+0oRpho86asQeQ7yOP5msU4T9dCIo8XcMh4JtAcRlacW0PHE5lXbVif
	 QPmBOunm3wHow4fe7qkvO1tP9x3NTAS5ju/xVCCDuJtHBzceI3zCUqztodX52VB5+GYkF
	 d1JDekaunfXqe11YnR0hsMdj5e6sD/E1SQkdcdAboTPUlkW8AZlb+Onxd4Zcyx+PL2ivb
	 qHae0/cmr7BJWzEIGpcLC3ylJ52loUF6XdjU6Tf2MVTJfLRnZ7K4AI+WTdPFFwZWa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject;
	bh=mdPDz/cJXcS5WfoynxgNwLo91ZKMjAk7ZIUsChTN1CA=;
	b=QUYnQf2z1xPjYQ12w6pUugkX67S3xVkp35FFk8ilbrPvl825IZYRtKIgexbyavC4Lmtn
	 EWbfApBJomlREpfKUS7N/D+s6ztGE0WyOBawBYKzvI1pKF4xj8RbaojqUEWROQbQxN1A7
	 ahtFGsSLzpgYyUKevR0tnxihL1qj1EMXy/kBv00l4Hn/tnAcunmTI9HR7JhtVDNX5UB+w
	 HOELYcFJXwdrECZOa2tpucaYZNegIFgtkTwvYk+Wd7bkb3eSJlEauCoPA0SeAhCNU2dTb
	 riLAS+3s3GND385VO86bdeUjSUXr02phFesFTDOKLqAzk3z+N1eyoMsf5IfUCurTBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SgZjFcnp;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606A9606A31D
	for <audit@vger.kernel.org>; Fri, 18 Dec 2026 05:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SgZjFcnp
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b067cc4bdso210301885a.0
        for <audit@vger.kernel.org>; Thu, 17 Dec 2026 21:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797571850; x=1798176650; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdPDz/cJXcS5WfoynxgNwLo91ZKMjAk7ZIUsChTN1CA=;
        b=SgZjFcnp4A051vC5m8tHJ2VbeIz0p+uJSEo7+zfBnzSAkLeZ4w8TlTwsocLqL8cfSj
         uNdmUAUrXMRSRhq3UOXKrNbzw7dwsvinxL0tcaWdTGVnKTuit8t9rJfKkNZG8pmCAdTT
         21F5fAMok0uWD9FYn7qSnJgtcLcJT+f3APLsVn8svvELh5KnuSOHstRB0j9JlmvvGy8Y
         loyqyZouE4pHoiSxcks5oUgQh6qm4+5s6P6bC7nIe7SQuGzVV60ySv+IJCbrskB+41T1
         YC/O6VaGvtXBt5PPSdKL+ZCuzNZg/Ljpf6hwKJfsiMdduptVQzluhjKGyUU2OC4/hz39
         BWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571850; x=1798176650;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdPDz/cJXcS5WfoynxgNwLo91ZKMjAk7ZIUsChTN1CA=;
        b=wILgLKzvHw9w/eUg8JupnYziTABpnfFcP376nCGCcBduhxntbhw5/GxpQ+Ek+DMv5e
         IHViq3wVisqwKa9PMm+NNoULS+lQ0u/tlMwwihectj67ArZKdDXTmjiCUm4TFt1MZt++
         VeV0e0C1vzujEqoATuuONWTs74Rk/AfjV830ovdWyQ+byFB2SEKz8L2WPi5pZSG7jeqD
         xji0CHwVicUpy6+EcUKUqVxoYXd9FFDChSrsMXli+NLFChlBOprh+aM7BUhe84KalTqO
         8x7ZDp5SDFWvHcaudy2ku1srrl3ca+lsZtqpfZ7jF6YXZPVXFKzLoog/SG7tl5gapZvD
         wMoA==
X-Gm-Message-State: AB4q+uGvVstUeNFhJ7gnpVxdzsj9NduZzXhfzGGNiTvSJtp8udpcVGTF
	wJ245D8lPV2psjduR8fHqksWFZYMKopKBguliWichYHYVxH2+MYokYzPeWIkW81Fcg==
X-Gm-Gg: AZFdTZeJa1qu+OlMbfQXGKkigHUgesPsz+YJ+gGlfmzrs+C8WXi+CGCFfDwgogHKZxA
	7WOfOYcwO7CtwMIQ6vwrvsQOmI30m1vPeqAgcTaqsXX68vabRqETRHN+KMdHOcsvoj2JJ4tuqHC
	mS2rLT2hurSjnTzWBtqD21NjvjK756YRoCKbUAMqfL8QUE+93GqMBMRBmIAifHRjlQZHAofmqb0
	2GQsrPTeczqC7z21MEz8WQbqkpzapfmwGX7jWgNvsjDHh8UshYSl9hHgSDz6xw/U8ntwHX5NWUL
	ia91ssEcT0GVKGjlhgMWqFcBE4FYrfjOb6LArVIitSOQLElUmQxQdtgGh1aex/DYkbTi9PMk0Vq
	6jKmTTXZ8f4sXlnfobfEb9zXmA6OHmEM6KIC3CyOwcna70+hbZTyZuf1vdlydQDWutD2u+zWtso
	XzUbwOwt8kWTx9aIu9Lf4L3qV/ch/rNZSwgKYdTTiNZspJIlFXoRGia1m+5Uim16lGakUbfSG5n
	3O9r8/QZBODe6eBI/U1ZNOzHDrtEqO4HyOnEdqxpbtEJUtYGyBv5rgPlAx758nv0wkBpsXrN/8t
	5W6Bt031dOolvdGomxU4beaGCM4Y5CcW23kgoWXEjzcS3Ykvcp1cbFfGyOW+XYspiy0UB6awqEG
	IsyyM4gyj/njFRzuVcc5iEyp78fSGV5xieME7fQdpF+NVvbyzX27B7opqITVvEEo3VsIr60J6wB
	5j0R0khB/8yrg=
X-Received: by 2002:a05:620a:c44:b0:94d:3f5a:f95 with SMTP id af79cd13be357-94f12ba03b1mr771788985a.53.1797571850320;
        Thu, 17 Dec 2026 21:30:50 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm576469385a.2.2026.12.17.21.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:30:48 -0800 (PST)
Date: Fri, 18 Dec 2026 00:30:48 -0500
Message-ID: <6952721a2cfdebaaf667caab7f19dc82@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: audit@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] audit/audit-pr-20261217
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

Linus,

Six audit patches for the Linux v7.5 merge window:

- Retain file paths for descriptor PATH records

The fchown() syscall and other audit_file() callers did not record the
pathname even though file->f_path was available.  Fix this by taking a
refrence to the pathname when it is passed into the audit code, dropping
it once the pathname has been logged into the audit record.

- Compact the audit_names and audit_context structures

Reorder fields in the audit_names and audit_context structs, and change
the file capabilities version from an integer to a s16 to reduce alignment
padding.  This shrinks audit_context from 928 to 880 bytes on x86_64 with
SELinux enabled, keeping it within the 1kb kmalloc class.  Even after
adding struct path to audit_names (see above), the audit_context struct
still fits into the 1kb class.

- Add missing syscalls to the audit signal syscall class

Include pidfd_send_signal(), rt_sigqueueinfo(), and rt_tgsigqueueinfo()
in the syscall signal class so target process information is properly logged
for audit rules matching on the signal syscall class.

- Use rcu_access_pointer() to for fsnotice NULL pointer checks

Use rcu_access_pointer() to silence a KCSAN error when checking an inode's
i_fsnotify_marks field in handle_one() and handle_path().

- Annotate the lockless read of the audit control lock owner

Use READ_ONCE() and WRITE_ONCE() to quite KCSAN warnings when accessing
the audit control lock owner information.

Paul

--
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/audit.git
    tags/audit-pr-20261217

for you to fetch changes up to ab8541ae9f34ad9254bad4cc9b7d611efe550e60:

  audit: use rcu_access_pointer() to test inode->i_fsnotify_marks
    (2026-12-08 22:08:48 -0500)

----------------------------------------------------------------
audit/stable-7.5 PR 20261217
----------------------------------------------------------------

Babanpreet Singh (1):
      audit: annotate the lockless read of the audit control lock owner

Christian Göttsche (3):
      audit: compact name entries and context fields
      audit: return the collected entry from __audit_inode()
      audit: retain file paths for descriptor PATH records

Jeffrey Bencteux (1):
      audit: add missing syscalls to signal class

Jiayi Zhang (1):
      audit: use rcu_access_pointer() to test inode->i_fsnotify_marks

 include/asm-generic/audit_signal.h |    3 ++
 include/linux/audit.h              |    6 +++--
 kernel/audit.c                     |    6 ++---
 kernel/audit.h                     |   16 ++++++-------
 kernel/auditsc.c                   |   34 +++++++++++++++++++++--------
 5 files changed, 43 insertions(+), 22 deletions(-)

--
paul-moore.com
