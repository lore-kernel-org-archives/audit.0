Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665065;
	b=ES2S2YTj8MoEhHxjJATBrsnbrpaENgHDsucOVqVYZbKehV0izCBx0dqCiMtGKhKEde/P
	 uEX0mryUHc4e0A492MVqBlVIGSZqbPcAxRI09B1qBs7JywMxcLAaK8ZUm26Wg2FU50aLF
	 NQlplLgYxTPddn+RmNnSnxGDSIsPe2IeKBChxoUDZdse+BjpPNOp5pihAwibOBM3Q4o3r
	 9eTeeu1hJDq9wGzG3b0MsUAe1Yb8f6FlW8ARqNtohSRbimmsTAaINaoTtD9qwFBqZnzxm
	 hYnjv3Hj88vuqX/Ch8wgAmBTfj0GmfeqK6ESfnaFcRNStyP4glQNrzzgZ2Jkrvybisw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2R383iPU5J8WZydEh1GauPogCpZGWFf6lgbBqCH/V48=;
	b=FBcaBCSPrtpmkJVzTnOKpNBWQYxrkWGM4gUzFarfsvAo7/y6VLBavxer2GRBA+DjWa/T
	 SLZdHH5NCoZoz1HA9cSUJeCDm+5rLJ371IwkV3C/36rxcuspjGxFrPUGoqISPCYst2689
	 Etgh2dEZClA5ACdQpKoiSpdvLOQ3fpvgUwQPxERdySExsyp8GBkZkCkL8uW5QTeOftKRT
	 +h5pWXLIamkcAvcfkCn2q4hYtvZabMfyRbd5pe3Fsk0reO8ODxnV3964pF2KjUeWpKQRB
	 yDDlvnSBmxB3CH91QLhfH54DTI7HOgrDlS5qi+kLXQCh4COE2VCrfH/xgchNH03cryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9m9VSMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC58606A31D
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 17:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9m9VSMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9CA1F0093B
	for <audit@vger.kernel.org>; Mon,  7 Dec 2026 17:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665064;
	bh=2R383iPU5J8WZydEh1GauPogCpZGWFf6lgbBqCH/V48=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=e9m9VSMICtNnKvkjFzOEey4FAg3RZwOGwBDlQbpXmhb2A900GtEHZTrpe3QkTCnMN
	 wnV0LhRawA5VRNU3Tkvcs9MIC7VF7m9q9CuhUTNwCo8MlYcPwlHfvmJmh6w5brO53D
	 UQdBwTRm88BcjoBliomgULJAjKtnUFyXPVl80XTxbEHvtSaUkLTiy1VmFJbfTc4+s1
	 9Oc2UlhMfSuvKhzgE6ZKW340D4sbbCD28NNRbgOTO/G1206X19EZPUa3c94v9cZX7h
	 nmQa9SRW58KUPXYBFpBs4QL4mAvEA5SRaF+8nwv3PE1usHI3B6oiGBa+5rg/byjMtF
	 urFlt2Uy2cG9A==
Message-ID: <sashiko-outbox-254626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] audit: preserve exe mark directory and inode in
 audit_dupe_exe()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: audit@vger.kernel.org
In-Reply-To: <20261207162237.1535137-1-maguicai@kylinos.cn>
References: <20261207162237.1535137-1-maguicai@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:37:44 +0000
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] audit: unmount race and post-unmount panic in audit_dupe_exe()
- [Medium] audit: lost update and torn dev/ino copy in audit_dupe_exe()
--

commit 2b601070ba2670830ee66478df108f0a89b7dd8f
Author: Guicai Ma <maguicai@kylinos.cn>

audit: preserve exe mark directory and inode in audit_dupe_exe()

This commit moves audit_dupe_exe() into kernel/audit_fsnotify.c and
duplicates the existing AUDIT_EXE mark directly from
old->exe->mark.connector instead of re-resolving the path or reusing the
watch event's directory and child inodes.

> diff --git a/kernel/audit_fsnotify.c b/kernel/audit_fsnotify.c
> index fa33d57e43207..0a95017c42e9a 100644
> --- a/kernel/audit_fsnotify.c
> +++ b/kernel/audit_fsnotify.c

[ ... ]

> @@ -116,13 +108,70 @@ struct audit_fsnotify_mark *audit_alloc_mark(struct=
 audit_krule *krule, char *pa

[ ... ]

> +int audit_dupe_exe(struct audit_krule *new, struct audit_krule *old,
> +		   struct audit_watch_ctx *ctx)
> +{
> +	struct audit_fsnotify_mark *old_mark =3D old->exe;
> +	struct audit_fsnotify_mark *audit_mark;
> +	struct fsnotify_mark_connector *conn;
> +	struct inode *dir =3D NULL;
> +	char *pathname;
> +	int ret;
> +
> +	pathname =3D kstrdup(old_mark->path, GFP_KERNEL);
> +	if (!pathname)
> +		return -ENOMEM;
> +
> +	conn =3D READ_ONCE(old_mark->mark.connector);
> +	if (conn) {
> +		spin_lock(&conn->lock);
> +		if (conn->type =3D=3D FSNOTIFY_OBJ_TYPE_INODE && conn->obj)
> +			dir =3D igrab(conn->obj);
> +		spin_unlock(&conn->lock);
> +	}
> +	if (!dir) {
> +		kfree(pathname);
> +		return -ENOENT;
> +	}

[Severity: High]
Can grabbing dir from old_mark->mark.connector without checking
FSNOTIFY_CONN_FLAG_DESTROYING or pinning dir->i_sb race with unmount?

AUDIT_FS_EVENTS omits FS_UNMOUNT, so unmounting the executable's filesystem
never invokes audit_mark_handle_event() or synchronizes on
audit_filter_mutex.  Because fsnotify_destroy_marks() drops conn->lock
around fsnotify_destroy_mark(), audit_dupe_exe() can grab dir during
teardown and attach a new mark after fsnotify_unmount_inodes() finishes:

CPU0 (umount)                     CPU1 (audit_dupe_exe)
generic_shutdown_super()
  fsnotify_sb_delete()
    fsnotify_unmount_inodes()
      fsnotify_destroy_marks()
        spin_lock(&conn->lock)
        conn->flags |=3D FSNOTIFY_CONN_FLAG_DESTROYING
        spin_unlock(&conn->lock)
                                  spin_lock(&conn->lock)
                                  dir =3D igrab(conn->obj)
                                  spin_unlock(&conn->lock)
        fsnotify_destroy_mark()
        detach conn from dir
    wait_var_event(...)
                                  fsnotify_add_inode_mark(..., dir, 0)
                                    <-- umount hangs forever

If fsnotify_add_inode_mark() runs before wait_var_event() completes,
fsnotify_sb_watched_objects(sb) remains non-zero and umount hangs forever
holding sb->s_umount.  If wait_var_event() has already finished,
generic_shutdown_super() hits CHECK_DATA_CORRUPTION on the busy inode,
poisons dir->i_sb, and frees s_fsnotify_info, leading to poison dereference
or use-after-free.

Because FS_UNMOUNT never autoremoves the rule, old_mark->mark.connector is
also left detached after a clean unmount, so any later watch event in
audit_update_watch() or LSM reload in update_lsm_rule() hits the -ENOENT
return here and triggers audit_panic() and rule removal.

In addition, on error paths after igrab(dir), iput(dir) can drop the final
reference and enter iput_final() while holding audit_filter_mutex (and from
audit_update_watch(), sb_writers, ctx->dir->i_rwsem, and
fsnotify_mark_srcu), inverting VFS-to-audit lock ordering.

[ ... ]

> +	if (ctx && dir =3D=3D ctx->dir &&
> +	    !audit_compare_dname_path(ctx->dname, pathname, AUDIT_NAME_FULL)) {
> +		audit_update_mark(audit_mark, ctx->child);
> +	} else {
> +		audit_mark->dev =3D READ_ONCE(old_mark->dev);
> +		audit_mark->ino =3D READ_ONCE(old_mark->ino);
> +	}
> +
> +	ret =3D fsnotify_add_inode_mark(&audit_mark->mark, dir, 0);
> +	iput(dir);

[Severity: Medium]
Can copying old_mark->dev and old_mark->ino before fsnotify_add_inode_mark()
lose updates or copy a torn pair?

audit_mark_handle_event() runs under fsnotify_mark_srcu without holding
audit_filter_mutex.  If the executable is created or replaced after
old_mark->dev and old_mark->ino are read but before audit_mark is attached
to dir, fsnotify() delivers the update only to old_mark:

CPU0 (audit_dupe_exe)             CPU1 (audit_mark_handle_event)
READ_ONCE(old_mark->dev)
READ_ONCE(old_mark->ino)
                                  fsnotify()
                                    audit_update_mark(old_mark, inode)
fsnotify_add_inode_mark(...)
audit_remove_mark(old->exe)
  <-- update to old_mark lost

Once the caller removes old->exe, audit_mark keeps the stale values and
audit_exe_compare() stops matching until the executable is replaced again.

audit_update_mark() also writes dev and ino with plain stores without
WRITE_ONCE() or pair synchronization, racing with the two separate
READ_ONCE() loads here.  That data race can tear 64-bit ino on 32-bit
architectures or copy a mismatched (dev, ino) pair.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207162237.1535=
137-1-maguicai@kylinos.cn?part=3D1
