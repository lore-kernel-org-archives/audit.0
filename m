Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962514;
	b=SsG56r/RjcYxIKW8OFTIpmoFMLuN4LrNknkOXiddIG8i6iGpRWH17fBW34d9JVZqAzet
	 knWyc4OZi8WBbCiWpU6eeVxEa972oCWJB/13KBEwJaeYfuL/yd39tXC4zccv1LJBJZQlw
	 4QA03m84YXojuGly0HJJiTl5gcHB75rUft0PbBeT8F9+thzmN/airTAFavYBXxK8ZMeMi
	 SXXolaLd2lNSCF/LnvLqEetq76Zeg/dMMhdermFvyQ1TNfGaQrjndpW+HTlMQswxjRqmH
	 ZtfanAhBiCa2jAx+P8ekAQY13b837TVD02qvMMuJg9n1cPrt9JMpQOnKqj4NLmEQ0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962514;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=sGhItM4V9f71i2xqIRGvOeQ+OGHAuHMAnX2b+rigdCM=;
	b=w+eQb8b1H6yIIKjzWPoyDuPJphr1pY2GS0vptLyTWZ+5EYEyxkJqFR9245S/2peH/4YC
	 648MMRMUR2Cqg5hMffNfTT58aJLtXgh5F4fR5L7s6qqRBKgRfDG4YXlTDuctmu4nsAk8y
	 Arr9eGyz3+gTOyCZtUAS3auWYQqYimRXAR/8LBiTamRrL4bofcnhG85hAjOgm3A1povVf
	 jy98/Kb4ZxP/P51TLP/hjXifx+rM6ZvGsyPEs7qjMyj64tWA4fDs95V5K5dSiJso3nk29
	 l2SmdltLiVPO7ZQ/hwpPKtC8GIRk+aApw1MnB8bx+sjTpH0ipuarYZKibsDk/WpQn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzSvh1zh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3867606A338;
	Tue, 22 Dec 2026 18:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzSvh1zh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC721F000D9;
	Tue, 22 Dec 2026 18:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962514;
	bh=sGhItM4V9f71i2xqIRGvOeQ+OGHAuHMAnX2b+rigdCM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=CzSvh1zhJbfhueXH2VATjsVuEMpt4S/zChFjBdTwJRuhWOh0FDrQxP0lhLZ13i7EO
	 V0wVpn+3G7w81wmfqd1pHgp1O6ZwVMwd3dlboE5M7Dny0Trgq1hvb6gMyHoGPE2948
	 9TGqtwEbn7etE5r8sVwmT5EGoI4luWzmIvD/1fYcEd+JYQ5bn3lScF0gsj09a14ggb
	 Ypd/7qkgQuK/Px11HPCfSI2lNHyMlSNejXvuL/uBtsqJETMoMJLC4zcZuB1NEQpwZQ
	 TOEtpX9VA1iiQszNfwNNOFsINtKbdNDfojkehOXQ31+DBrxEYX7e5WckLSbgDSMtw3
	 KTOU+Ipll6Cew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAC43808236;
	Tue, 22 Dec 2026 18:01:54 +0000 (UTC)
Subject: Re: [GIT PULL] audit/audit-pr-20261217
From: pr-tracker-bot@kernel.org
In-Reply-To: <6952721a2cfdebaaf667caab7f19dc82@paul-moore.com>
References: <6952721a2cfdebaaf667caab7f19dc82@paul-moore.com>
X-PR-Tracked-List-Id: <audit.vger.kernel.org>
X-PR-Tracked-Message-Id: <6952721a2cfdebaaf667caab7f19dc82@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/audit.git tags/audit-pr-20261217
X-PR-Tracked-Commit-Id: ab8541ae9f34ad9254bad4cc9b7d611efe550e60
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f24c40faa423434b9e0a44cbe2ae1680dafa6937
Message-Id: <179796251308.1050280.2466498122426983966.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:01:53 +0000
To: Paul Moore <paul@paul-moore.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, audit@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: audit@vger.kernel.org
List-Id: <audit.vger.kernel.org>
List-Post: <mailto:audit@vger.kernel.org>
List-Help: <mailto:audit+help@vger.kernel.org>
List-Subscribe: <mailto:audit+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:audit+unsubscribe@vger.kernel.org>
List-Owner: <mailto:audit+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 00:30:48 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/audit.git tags/audit-pr-20261217

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f24c40faa423434b9e0a44cbe2ae1680dafa6937

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
