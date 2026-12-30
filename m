Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643135;
	b=rDgt8Nhd4xsoJxBySliBFVoSPK97ci3HqRBCK3YbmHVxbS/IIt2aCZ4u7t2pv9h2kIhf
	 3bzTJMOlE4QwbEiQG5b4MSiC3JlcFKW7l0O9Wpj32RDJEJfZ6jCB1xiYYp+3U4a4w9OZz
	 3DYM+X9gdQ/E7IoULxGqr1xvamABLfkx/53gYIryrOMxPMNDhcdJohw2q9SJAATxK4rR+
	 da25wbuwqirlpHgy7I1aRiesD/XoKQhkMnGfDji4kTPVYYWlXYqdx7TSJRSLsVZ0HGB2N
	 vJC+kMi3YZd+x2OOKykwuz7lk7v4tAj/HL0B1BUXEbsWsPlnJem2pCLG6g91mE4xe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ajee5/YrlqbVK48bhL7AvCBCbZwn0EjNYiw5azPfAcg=;
	b=FtS6dZXqky1icTRbSC979tcNU9TTpwp5zrVOVsqtaMXd/XWN7y6DzmjaeisUznxX/7Uv
	 Vj939enhP9dI3gqVDC4yVwp/9C7zJn4He4rfwUbNxZiJqzFlDlFwjPxJOoNCNv2tON3ku
	 uXiQboYj/7mxevijlQkpun3jLrtMwI15z8ZE3O3N/TjneICcoSdt7EYuoR0ePLRIYMYe8
	 bLd5i/Jxa4C1JdXmWxwzeMxCESGBHe4hmL77JyR/OnZJl6VRwF19BEs8xfNX8pC1RqU3T
	 kvqI2K6F/IpqdWYUtAGLcquG7m4PEQT5cyyQI5iqkANpHI5mAwQsopoZ7FCXLQeVs7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmAVIAjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9A3606A31F
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmAVIAjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F251F000D9;
	Wed, 30 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643135;
	bh=Ajee5/YrlqbVK48bhL7AvCBCbZwn0EjNYiw5azPfAcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QmAVIAjSqYzB3COqkrF1qNsxnZIHrsZrGcX4hph0kVy0YCs5JzZGdmSsSnd625dpl
	 pxfgKhc2RGwTYUPfSmsM2DIikXmCLM+Qay2+tdbE5nv1dkhqkGrjqFuXCTtGnW3CS5
	 6Y365gPr+g5A0uelEVLP1yeb+VMBLMc1hzUNLPiKGAQfEek8WZKqD1T6ikqfpWk+Mp
	 RVj00KebdsuB8FULVeXygCLSAyCmE/YfEsS/ftH3CGCqbWL8mypvgtjBEsAVWL/QpO
	 lDVMBppnf3gE/1NyGd8uT0woPO/KBReB7tpIu7vv839I2lk7bnCtruaXKDcciW3Q+E
	 cBBI8mfdyCGHQ==
Message-ID: <sashiko-outbox-292968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] kho: compatible string and warning for the
 bootmem rename
Reply-To: sashiko-reviews@lists.linux.dev
To: "Seke Kazuru" <kazuruuni@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <tatashin@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, liveupdate@lists.linux.dev, "Chen
 Pei" <cp0613@linux.alibaba.com>
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:05:34 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("kho: bump the compatible string for the bootmem rename"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229150506.1644=
-1-kazuruuni@gmail.com
