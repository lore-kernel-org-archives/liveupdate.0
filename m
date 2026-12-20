Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784886;
	b=T9IxaD57uLOrYc3F9kgFHfVB09G4Xqv8ZaLAb64dijdmLhU2leo0aJM2ARj3JakXUN/v
	 NCs7nEA4Tl7sAgWmCpvtfSZnhxQxWuuNPL0OXeIhiLEx6uA6YI9pXZ3rXqOwCcwAzWuoL
	 KGxU89Wlgc2Jcu9kVQQrMFISs6mPGEafQEpkRz6AEJgp3LZjohQoi4BxS9jy/igM/Z8AR
	 PnCLa4blgsWcCgqZn2/S2e8hOHEE6WK7/JUzPG0lNzFbCqGn8ZQOOY0geEDxZ/pjpYvYW
	 Dw8MWT48u7gz5AMOP/EaEpDj1kIcPcBuDQhJBDcvezPLYPLz+sYJFTL7VcJdfpbajNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
	b=oaVaAmvxZYmvw+U9SLCknUiD9V79VuJk0JjQqT2fKCJxmG+WTs/CHvVismKN5kK0SJZt
	 WIA2KzmNg9AOQXPGKrNJ2/3ynfKO/YXJUiTS5uC/CCukQUwLQzGTFfcej/Fu4S6TsTmND
	 Wr/auIJcGcf2O7ePkMftjNjrZmUHDKLMFpRacggrvsyDpwT2NUUzXgKrIIe7qz+D75EPn
	 9iYFXHLv4TWl3Wj35dS3h1Ef0kGRkDpVWrS5VfqdQ/LfkyY6fxg4B1/3dgEYBbncLRgEH
	 Clb8xlUdaQuoFT+EJiZ0HKv1wdODuWy5Trfmlk8Xrz9+bDn+RFZHG9OXXnfShENs+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=me0hQF86;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDFD606A325
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 16:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDFD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=me0hQF86
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14925795e9.1
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797784884; x=1798389684; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
        b=me0hQF869T56CoDpl5tjl75V+aiFXfEsKxH56EznOoneR+bWhGH6rICTMu9rlhV2gg
         tMI3+32ALjLqDCV1Eqogc3FP3KA9wunVEwVvbWC2kplyrAcvYTGkpTRkytmT6Ep1ByEu
         IVJhy0PMELQm9Y3PW2Ebhx2K/MFu9yWHbVdDg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784884; x=1798389684;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWZqua8BH9X5M7oqMPkRoAWIW8DEox8f7dUXPUcVyIs=;
        b=ymcI48Z6BNzmpo3Zqy+tIpBsvwnuUuAqWlpUlnxcIc+IWYtBGEBTsQHN5tiw/c3pr2
         Jyq0pkM79o3+7msMLZ4IXiJ/e0zH2zUKAB27TWMKtXxGoyFNu9FsGC9qQ1Tsr8C/kwul
         bsv3qdJRw5uxOcnu11g871twYpjygJS9XKEJh7Mt6W2n1O8qTW+BR8fB6W+hM9AeKx9e
         7hFrNevC8Xi6N01A4cWXMTw1ihjC50+ESTZ4C64KdcufTFs5NFgvfv0V5wuSbA7lDP6Z
         7TT/+UBkPNfHXjzGnROqx+0P1P13D/cl2jxlqXxS2Lbbm56wxHRC+bePf7oxpUeVmLUS
         8L8w==
X-Forwarded-Encrypted: i=1; AL+hErGHugzS80EXbAU7OjnZIbdcT6AjSQf08Geico7itBkOXaU9IZ9S0yZz7Em7Hb5+QI7o9IgSSJddTRE/@lists.linux.dev
X-Gm-Message-State: AB4q+uFXzKwyeZ/MNtOjAvMp0l2gULxdqfJMuoNhyUlVDtNCsQn5umIc
	hq9gvO4Ff5TkJ9NK0Bdl5lTJfG/cHMxEJJvRhWtPniIbPRB/ax+ZdSfmwUdT5sNcV6o=
X-Gm-Gg: AZFdTZfJOP7LhX2jx1kZJ6KMJcEy3D61YnB186EgTdzbyHOIZGUIoOCtaelajau5CP8
	yh2JCDhdhK7uvZQxvGufYCA9icXOLFQM/NG0jxjC+84S0vVGjawm21DMs5KHyky+xAZsJ4Q/HrC
	t1cmvOMi2kGLGIY1RB2gUXEfol7fPLeZnyMxOx7Nf/mJAHBIWf6DAPcKDRljY+erRUGeUNppMCl
	BoZg6RgIrILC7T9wV6cTpMajouWYR1Y7iNVBWAWFCBlScskxGeVZHkXxjWLJksUuTBKI2YPrkG6
	RTK1oHP2CtJmTDxY0Ru3WnZkKVCKC5/fsRXyT7BFVB5qvwIPylP5WzqwhmzW0PImdxMS+mMyDkh
	YpJqWVl2bp5IOFAk8YGiSlTc7GrYUgYtLJOjaQT0F0nbOTXk+BXKX6teY0lAZidEdUL4/5I/6Fn
	+GxTH/jGucOh6Ag3IXhWhzqvqgWw5ZoDdibh5XKR/2lVPZr4bJQxkGJ6mZr0IzXe7Kh6mGdpFV7
	bMZcsPQZJf9vq4XwdPBgGxLW8Vooz8mHi+2bIHqOXK0In0r41sVZ+7vtLmexrqmB8bMNAkePgHG
	jWProqxPuF76avO6dazTabl0YKU5paNuxQFJqYmE4r3j3Rk/VnkG575ZQX23wvVFuYhBGmkw4wo
	NrkTakEodZYa/J4QR+MgOcmKhteXjwZatEBFEuZQRGSCAddp2eUdZIHZLMxP1MXyV34uWZxqKtJ
	C+l68oXdQT1tYJ7kRqYCGl7S5d/ANmLqYdKktG12hSNd/BeUxykM7fIOfS71gknkNW7KS3tkmtA
	401QYzszQkTJKjiba6/rlIBTlxIoKqvCN8DVY5P15U=
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdb2575f87mr88852605e9.8.1797784884302;
        Sun, 20 Dec 2026 08:41:24 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm116794595e9.3.2026.12.20.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:41:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:41:22 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, liveupdate@lists.linux.dev
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, leotimmins1974@gmail.com,
	David Matlack <dmatlack@google.com>,
	Samiullah Khawaja <skhawaja@google.com>, kernel-team@meta.com
Subject: [PATCH] liveupdate: Don't leak FLBs whose files are finished before
 retrieval
Message-ID: <84f7907575eb8f7276df16a87892907aff0d8d17.1797784803.git.chris@chrisdown.name>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

An incoming FLB's count is loaded from the previous kernel by
luo_flb_retrieve_one(), but liveupdate_flb_put_incoming() drops a
reference before it retrieves the FLB. If nothing has called
liveupdate_flb_get_incoming() by the time the first file depending on
the FLB is finished, the refcount can underflow and we never call
->finish().

Nothing in-tree hits this yet but it seems pretty clearly wrong.

Leo found this in March and Pratyush posted a fix which retrieves the
FLB first [0], but it was never applied. Since then the count has become
a refcount_t and the retrieve() status is remembered, so let's do the
same thing on top of that and retrieve the FLB if that hasn't been tried
yet, then drop the reference.

Link: https://lore.kernel.org/r/2vxzmrzlfq4e.fsf@kernel.org [0]
Fixes: cab056f2aae7 ("liveupdate: luo_flb: introduce File-Lifecycle-Bound global state")
Co-developed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
Pratyush, let me know if you'd rather not have C-d-b :-)

 kernel/liveupdate/luo_flb.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
index cd715a7c1d99..ab2019c7c101 100644
--- a/kernel/liveupdate/luo_flb.c
+++ b/kernel/liveupdate/luo_flb.c
@@ -214,16 +214,19 @@ void liveupdate_flb_put_incoming(struct liveupdate_flb *flb)
 	struct liveupdate_flb_op_args args = {0};
 
 	scoped_guard(mutex, &private->incoming.lock) {
-		if (!refcount_dec_and_test(&private->incoming.count))
-			return;
-
-		if (private->incoming.retrieve_status <= 0) {
+		if (!private->incoming.retrieve_status) {
 			int err = luo_flb_retrieve_one(flb);
 
 			if (WARN_ON(err))
 				return;
 		}
 
+		if (!refcount_dec_and_test(&private->incoming.count))
+			return;
+
+		if (WARN_ON(private->incoming.retrieve_status < 0))
+			return;
+
 		args.flb = flb;
 		args.obj = private->incoming.obj;
 		flb->ops->finish(&args);

base-commit: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0
-- 
2.56.1

