Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056079;
	b=YfCJD+7mC+ZM3vvZC6mvWGoJOWJ3ffJhF+jYs1wzkJ+kxiu9oE6WhA8oYRyOR78bLNdo
	 CX3rmhTpQmV0UDpFioSIdD/9P+1tmHHxP1+Cgsb7MfWPPfrKy4Qk9pWA51go+XfdTqlKr
	 VlQj+NFSh+YvLUiras6Vjalh5xTZb85ZinNJ+I3VYwRRqFAey3W/XMnVJu+kmkWIE1itN
	 b379Vzzo2p2XREsyfwX4qpK8n/OBQ5vXvmV6fehZgv8JKt4zoz8kJwcSKuBoARaoOams3
	 rzICJUV8iOnRxT7Q6FSIJi8bcqa3CGeFG/buajx0bIK8lQaAqX5JU/taeEc+zF+egmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=bc/VjUmfHAeUnX0Q7sVygPjHft0I3n1FPRX6FMQGGNfKJUEZyXnrp9YNvNw+FbOxkzrp
	 5VIX55GowA2ZYskFPNO/qdWwAdVLI79UKYvVzzrmwiAz51ccAwVAqJ6JCy2uas3ILEN2B
	 +Yj5ErF1zHYWfLonu15nruF9OO4qUjs3j5HTF8zlvsXiQ35B4Zfq5RLU4IO+9VCCJNNfW
	 wdL1aYxEMPe9peoc8gIqZm5KSOWE3/2Vy3sX1HJLei3Vm2t8+uoUixpIOe9NF4kgemszM
	 rwYupR2a+luaEIVq4liBLC7P2hLhYZnnkzmU6CWY83VHmC/q74DmtraWivK/SEjmZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VTi7Iv4A;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736FD606A31F
	for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 20:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VTi7Iv4A
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1507238f8f.0
        for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 12:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798056078; x=1798660878; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=VTi7Iv4AZSPsg1QtzlrmD9B2HzesHDwzZyMyqfYD0CjtGVePVekgPB28TEgd9hUWhw
         es3pyZXhwduUuoYmeU2YmRb/kFRHhCIR0RKNapaRebL8WPERDwkXNsunBnER3QuBOaqR
         wHmWpRR2zRGLOlMhj6XgAVDwMVlnT6FLAv2oE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056078; x=1798660878;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=Y1d+ieSB8E0L5iGvtP9Qdu6i0PCpnrvLFXAl/wDE7jyvAcr+ZViidEySlbU0pqNJFB
         rS4udaF4zJCMHIBP924yoBnNPZXAtLC78QsMGggU5H14r3ZwpfNPzppxatYRDy7KlkXY
         IOybED1Jiv8/TCaTtvFXkp8DEhWUcTuBST9TPENlTzp3Y34ccfFdk6RxMvwpIN8MZtzq
         9kmJ5RMggy/RiQKwu4PZyY45675yvS+jp9c0+DkVcOwr4bLX0rUoJd/7XIZU+C3AK1++
         FabJFfh3/bQ22DuMPtjmJ4wpokDcTeXQAcOZk1hlOpQbIuKRxibiscBa5AP/zaAsXXng
         i07Q==
X-Forwarded-Encrypted: i=1; AL+hErE9ZRsYfsqsmpnsOFk3Ag3cmZpyZhVZclMc2vNNw31CjAf9EZZd1uiAhFv3bFbcv2GGtBkvlmLxCwoG@lists.linux.dev
X-Gm-Message-State: AB4q+uE8F/RG4LFb+3m2xmuDo8qydLvoY5ZnaAkQfljivaudKl1bbMrG
	c2bxKhr2M7nU44k8OAwnwYHjwslGk+uUyD3OhKN0XS80qVjx+wTJvZfHvkZSv7UIVjg=
X-Gm-Gg: AZFdTZfCa7hYy3dT06zoSFrPDE1trYX7O0snHYZSoXNTLJt3w8LIl6OrKZTGH0xLItW
	TjpqQHd6WjdRtX37Dw7MyJeoqEMw1jUTle/Ku2+cmf4fQq0Fq18AmGJlctpY3XJ86YoSu3Q61WU
	u8EuIVTiC+L+qeoPfrtrN48e8/8l9tdeNUXeiUgAkw4nJ1SNTFqAVGE/qlSZsmWTu/Ne0U577pj
	o+VjEiKZZjPmE/Ai4ts1qqAhpSFiEwP7Nl2iL1cE2quAuCPdyA19mdXoS3wJKik1fn4QMW4NDJ0
	W6Qusr4KLdSTTwbJOi8hUvS5d+N5jm+NhjDAofJFB5BtrKNSbp4KsPPBxKueZEntoDQtGLso27s
	IaNnVKzxA/Ow494fNWXXG/v3c0wDcP24qx5vdNIxeHLyZ6f3Ed/PhU1tQiLgQH+bkDhbHLB3j/t
	PuDSkjc9rElT7/kyS2BBrcNroaOFeUGKufXqLtGS2UsBAZ8auX8UPUzQ34YyZRvHTzGJjWbgiml
	kLt7sRRqOLLZl4e4U51UC53ZNONl06MBelfYaJGJZ9EBcTM8aNSmPSMZzQ6UFF0C1fWGcjAQycG
	r0mPsU95tPKVA2fFeE6nnK5zrI2RireeqSYeTGpiSpL7x9oV8N+mkupo+MxS8MpjA2IemE12TnR
	dqDHBRzivcyl5iSmwOYgWALjGscxP3s7iLu0WsWauDawiqFtvtEXBK2Z4oN4W5Hsn78Ya1+m1jG
	PSqYNbOA7cKI78gnqyP9ZlWpAbCphHAauXBEerRedajHEdl7/qbFIxsTE1i68iXVm5Nr+AkrA5m
	qDtn7lr
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id ffacd0b85a97d-4eff7a21c2amr15958662f8f.5.1798056076970;
        Wed, 23 Dec 2026 12:01:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm11293861f8f.18.2026.12.23.12.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:01:16 -0800 (PST)
Date: Wed, 23 Dec 2026 20:01:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: corbet@lwn.net, linux-kernel@vger.kernel.org,
	liveupdate@lists.linux.dev, pratyush@kernel.org, rppt@kernel.org,
	linux-doc@vger.kernel.org, rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH] docs: ioctl: update the liveupdate ioctl range and
 contact
Message-ID: <aywoibSI999X6QCB@chrisdown.name>
References: <20261223154857.2321076-1-tatashin@kernel.org>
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
In-Reply-To: <20261223154857.2321076-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Reviewed-by: Chris Down <chris@chrisdown.name>
