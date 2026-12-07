Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680967;
	b=JABhCBlg3kS1XL+Tn+ooM0ZSQdZBH2evOcrQ9SGBthxW8I0okWc+VELJFX8WlA7qvFNe
	 ByArLBeJ/1RLKiMTZFP6omUYBzZIb889wef+Vp8yU6Zdd3mETIZyaO+yVs9wgZJQqPaF+
	 IUKYms4BRXQVbrIA03FaTlLTH3603b4O1zFY2DRvVhoH4qWQIOzlRtD63nUrL/lQi1Nw+
	 HTAH4TJyuWDVj0OXH8NYRfiLNmyNFC7pbpFcp8cnlkxqIAjY2tP0iC2sL4LyUCn7iiPIc
	 rd8vrALxrui9bkqG54/TmNCT2cfv6ayQB9aN6EvvKU+pICT6zEMHZqx/J+a7wYillKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680967;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=KrhHYHK/AmJqppDhMyrfEQ9GXByTtmqyWGUWMQl1Qo0=;
	b=RldQPpXPBrIKwIR9J0lZsnviDY2DfndgJIYIKwVgZJY4K2PieAa6Uz9pqQTBB11mHaL8
	 P5y9IkT9ppnOsYopkCSdlN8QubV/rtQpS1QiYkql8h8H31aGSb+iQ/5AP0W8mqprQtva0
	 c8e5mtFGOZ+PpwNHsMT19ZJ1RJZ2KujjL/swPSU2iffTjP2x4zGmYDOgZVD3hpvBPVQA0
	 F4EhSlqHiLYcUJ6VhUtZMW2hvyWwwCIl2RJpEjzARyZyKWFdV8b63CmBAv7IeUJqV+3NV
	 6cfKXPmP2aCZ9a3oin/k3NYbmfNXKmH6uTW9hHznMZNohmBLYu2VMT4tOI5u6kRBrYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld7u2vyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0BE606A31D
	for <liveupdate@lists.linux.dev>; Mon,  7 Dec 2026 22:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld7u2vyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B941E1F0093B;
	Mon,  7 Dec 2026 22:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680967;
	bh=KrhHYHK/AmJqppDhMyrfEQ9GXByTtmqyWGUWMQl1Qo0=;
	h=Date:From:To:Subject;
	b=ld7u2vyBiBw2ZOWCSz5SbgR7CcsaSsoQDNo7IvxfXOBxPL2Bgbzli85quKHAfRbB2
	 nuLEzH3phh9Z7anBN8B9eVIJl7x/a8CmzCrp4maGpYCyV5BWio1P3gzcqmiNZH1/Q+
	 e6pi22ZqJrHVvqAq/ucWh3udWaeidX/CCPeI6OnvMDLiMAhCLglB/W2LXHFE4LKHkJ
	 zeDi1pOOlhqRWWm8qRji5PWPLUk3gD3ISH2f9DXYkaroHDcM9bHt0Xl+WPvBiFiZeU
	 TiGDUbUN3xKZMExz3pIrSb4deneAvp0Bsx3ODcgksn7pgR5hBbPLmfGe8m/a8CIMR4
	 W3SKLYcNLtFAw==
Date: Mon, 7 Dec 2026 22:02:45 +0000
From: Konstantin Ryabitsev <mricon@kernel.org>
To: liveupdate@lists.linux.dev
Subject: test delivery to liveupdate
Message-ID: <20261207-misty-active-clam-8ea7d4@toolbx>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

This is a test message to check delivery and start the archive for
the list. Please ignore.
