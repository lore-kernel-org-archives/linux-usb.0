Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031252;
	b=sA/5z6yNHsbEb2u9J00pgjylyNvT/yaFmxtb0fxdDD2uqCKkyIYTDqIhfl/qgVKfeS8j
	 9Wh7mOkgDY1bTjSvWpfA8EjUmGw7s8PL6BBlZAA+AE8BLuLaeMCDnebiDF8i/Ayi4Xlor
	 qIHAMmnryRlFXgujv391FOf2UEwfXRDAKfvQCZIyCBUQe77+9udNX9oHsfRYi7eDarTSc
	 G+ScDqBhBwA7Fcc5056gXO6sTifbNB01QmUdxs7ZutoFNfAACtpPraHK2iA4d5ZSSQ237
	 sCPKdE87Zs+IYCMCdUN41xkItYPE1AEKNYsfGUsjISYz4jxNdfaVdjkDLHUL8nP0yow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yubjUdLOAnwdmV61T2shqD6JhRlcZKnvENY68gG8MI0=;
	b=30nYNSal5dfN72rOiYAUg0hw9PUPo5I2EzWBRic/eotBWlDYwOZEDVehDxei01qaY+xo
	 J7i7qnczSEKjxfi7eZ/N30uLEuoUaDs515S1h1ATWuE33X9VrJ5Iiq6IXJgFnHdHU8PYv
	 7PtRizf4CT6eD8lFKHp8gjcql4NrvrYS+/1orvMDtRNyULrKISX/LnuHVj3sac+pHTnOX
	 G1t+M0nAH33RU3mJ+Omw23vQBibyJkcQqxBaGL870d3XIqwBpLKvO1kkC2UbkH0O5RV7K
	 94YOgCePtmFH8skipH1vVNhZ7KH6cAUHcf0S9CnEi/HC3084HDzNYgp88MQB9hVlGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvrdIeuV;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D91E606A683
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D91E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvrdIeuV
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cde5a7d79b0so5204435a12.2
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 01:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031251; x=1796636051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yubjUdLOAnwdmV61T2shqD6JhRlcZKnvENY68gG8MI0=;
        b=BvrdIeuVLzjWM6pFE52v1m16wA4Mo2gkZEP+ygvcHGYy0X9SwqLe3h2xe2ZOp0bRwI
         yRAP2hoL+P32K9eAyd50Mh659BLcFZ0sadVxHa/iGK0ZJ8lxos1huY08CvzZCgJRoStB
         LLcQx9iTRiHl3Z43qpE06/Kt34KRwZvJ0Ix+TIMxV49vhB+rpd61OiChWZXJ2Vw4o6pm
         4wLaN59Rn5riOEDe7x4L/bmylFJtzazUXmXaT/llOApqtFj4FrWBgkncYcHW4hGhSd3G
         Gzrln9omMcWWI3D8VFhrlQAiymYbz3kNqWP28QXI2LuvpEiTyd5IP7z4xkFe7IU8VJgw
         oZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031251; x=1796636051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yubjUdLOAnwdmV61T2shqD6JhRlcZKnvENY68gG8MI0=;
        b=i+qIBsy3RGz3SvotI9ABl4AkeEiwgWlTcSTUsKTJhQDZmZDmOYOyzx63husgkPyoxU
         GAkz3v8Lde4zsaAlh0gY5A2UknF0SQ6Hr8TZEJXAO5NZJcvr42cm91Q0dT4RSu0LYCbE
         bJwTx+lvXMEO2F1Tq7Nvyhfqoj43jjV1vNpPkUh8LrC1MPoIWD5lNqUH9K9lSfqki7Nr
         NiF5KIcdiu5q6GNzos5emj54et3iq8cWpp0YhAQmx5cy2DlJomZL0NN7jVUMt/DRKm9w
         f4js+cM5Vn9ItvyjAf/S7wKaiAkeXhXI5AlkQgj832kPUFC6Utfsa/WwLnPaqZmP/A6e
         E6YA==
X-Forwarded-Encrypted: i=1; AL+hErHtvCNODDgNRTBWVFW5vb88Av8LawDvAlcs9gMuQG5haO5y4eWlNdCs05b/jMmwBf5FZRYMD5q0zE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j5dPNiDIw/cL3OeLdD0Y6j/nCDC2PvNs8ajTa52/96XiO/Y0B
	5onPSN4G1N5djilwDXLAigOHpeOB3z+yuXD8UjneQx5wvLwyDv9PUuQ+
X-Gm-Gg: AZFdTZduHLYsQ+hU8Lhd/sw+vAjfQHvk9Zl218Q3Shkwx8F16owvKjR7EeAKmkkUom+
	3vnEsuLUyvk6nKRRMXweIlKKlTVKzHfywIDLvJ8hWFvs91huVvhgS6mGrwA1sp+hKwC2uv6wIpB
	j7MH3bGzAYKKCQV3Ji9hPedhY3qStu17FWsq5HkQaB4SlLYn+mruIdf9Kh//WVdbsQ36Ccco0nu
	lcGUxoiAIcWrJyBsFzVkgcspGWfkj1/bJ1AUT2iKr137dDNuKNAosJMUCvSb0JGl1RJ+ndOoab7
	yNyxW2L2Zqq1Fg+PR4EC4BP47QzK/I5vyOojw5I2eQ7aVKOWPdJR6qZRoFAu1NcmeK2P0bEPVf2
	ztpDLe0MJtkizqJkD8I6yXUJSUR5herFIAnBj81rWw+Es1yePrDm759I+riwGEAk1MN7or7Sy+t
	AXpLTRjcR60nMz/5eBdzBcnfNLh1SkdhcWyBakPLFUSnC6ZsteFllbdoacMq9G6uSUtNzWapmCo
	6iYaP8yHY/KVDPWZL4reOUcGkHS72URMYIUKpKMqClV9C9s7cFWOdiu6mNFNObDhaCTkrRtBcAe
	8bANs07sKnziDnxW9YHFeM30omF21GBNGFGnC4zPErvdgH4TuEkinsqMUW0fL1OY3Yufk4h7nTJ
	j8VuvBNI=
X-Received: by 2002:a17:90b:4a4f:b0:3ab:1e1c:837f with SMTP id 98e67ed59e1d1-3b41c93542dmr33519285a91.47.1796031250465;
        Mon, 30 Nov 2026 01:34:10 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm54953442a91.2.2026.11.30.01.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:34:09 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Haruka Amakawa <macchacat@pm.me>
Cc: Breno Leitao <leitao@debian.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Slawomir Stepien <sst@poczta.fm>,
	William Chuang <founder@logarcheon.com>,
	linux-fsdevel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3] configfs: don't lock the root inode in configfs_depend_item_unlocked()
Date: Mon, 30 Nov 2026 17:34:05 +0800
Message-ID: <20261130093405.837082-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me>
References: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Nov 29, 2026 at 09:56:21PM +0900, Haruka Amakawa wrote:
> - Not tested: a depend racing with configfs_register_subsystem() or
>   configfs_unregister_subsystem() of the target subsystem.

I ran the same tests on arm64 (QEMU/KVM on a Raspberry Pi 5,
PROVE_LOCKING + KASAN, hung task timeout 30s), configfs-next
2e0fad9d2eae with and without this patch.

Without the patch, the tpgt_1 mkdir/rmdir loop against the rename()
loop stops after the first mkdir. lockdep says nothing, and after 30s
the hung task detector reports both tasks, one in
configfs_depend_item_unlocked() and one in lock_two_directories().

With the patch, 60 seconds gives 2468 mkdirs and 4414 rename() calls,
and there are no lockdep, hung task, KASAN or WARNING reports.
rmdir of functions/tcm.usb0 still returns -EBUSY while tpgt_1 exists
and works after it is removed. The configfs selftest passes 25/25,
and the syzbot reproducer for 8c0a48f6c8357c9da819 runs with no
lockdep report.

I did not test the register/unregister race either.

Tested-by: Lin Tzu Yang <rongh7426@gmail.com>
