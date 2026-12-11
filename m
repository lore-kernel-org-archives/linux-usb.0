Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001632;
	b=Wik2KDyoBHpDBXNI+h7l5e8C6pl+yCMdLLD8O4MJh0Qu3Og0Ro3kYWH5wQb7QqAuIrI4
	 NHOqRHU5cccUgTMlUrGf0tcShqYStIDGc2ueN3DCOX4axEPla9YXkGdBeLZd09ceot/k0
	 8Otu9F8z2+w1ShruT9zTp5eeSVDQvenbA4mZSc4v5yIY7npD/9a2DMgt+RUNsaZhDI4Ee
	 r6lni948qz1gizpKIOo+DHi2MBlM9g2UXgSU5kALuGeZKcNnG4tKifXo5PURq5A0z8Z4Y
	 60sa+FZT/0O5SR7F1Hr3YGWT/1BwdENia+9EWO3PBQ/yYEaJig3A5wL1K8JvCTRVNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
	b=DLxMPUBe+bzlsB2gDso+dSH7hEWWB7zunol/Ysj/xNE8ZjVBDtFWCMjuVhI3qIY5+kty
	 NeyHwpLWgwAwA4G3dujceuLpOmR4hl66tK5LXzmikO4LeTXkFOfgM207kFZNSq1+5iDGF
	 BQN9uu9Z7I4zFFIKETxXJfkd8QAD+Vh8htsnDU4/csAxXl3IzM/owmSse6mCWV6J12Mif
	 R+poTVkCyibX2jM/lu0cxbj2tw2JxTnz+/0ACQNUsvGnbt8kDAyONjB2qKVvgXP01TL4/
	 kYPvXsv8rPqd9IzFFvtGL/arAiLVA5AbhpVTaHXRhPNI0SJzoBLXG1Bwp9KWd5QlhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlVzS7xt;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6DD606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6DD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlVzS7xt
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2162087c88.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001631; x=1797606431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
        b=TlVzS7xtuig9A+d7Y0C/WiWYj9ELjwTvRF9Xk4f24CJ4q8DFTAgMYzROj1sY5U4ygR
         KRhtd48L6NzU4VLS258wtvWPKAL5qyKotQ885SZHULIz+3Z6MW3TbMXw2U6L5jUvakPK
         kUe72yLsFS3bZ4X0RASpIYB67yZyRPhchOFx40z2h3ZSD+jiQSvQbjLPk+mHH2ei71fT
         KZ/CsbW3wWgBmKS87Bn3KvkeNKXet6013L4RT792j1uEKl1g41Ki+BKSplb4JsaBwh+O
         zhmR7XzzSx3lbSNsMCKJZ+++xMvAGlIwFiMK/Q0BNboc5qmj5Zf/kL68z4nBKOvFrYw9
         0KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001631; x=1797606431;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
        b=qe2KYncggr90YBn1D5xq+HgXbNf5GRJuV0mvlzuRa4LcEI2Ba15mgCWsCTE5tiCw0L
         KGvMny1bi9XvqiBl/xWxifwHTAmLS0ghnFZhFL23FBs1eNWFuP04gbEHhXV72xIjBAiA
         UVSQo/WUX/im1w8uTw4yKxzibfbnrUAz/YIPjkLK+qTGAGll9VTj/Gkh7zYUxy3DFkOI
         mJ6VkV5LeSPHx1hg7jUps6+gsaYskiL+TlZK6lDKRMCHEq5Lb2EEUbtXBBvaJn4o0RBG
         o6YIYcwEOcooaBh4318Oq7q6PlSHIJxpVpXPAD7bhB05C1JdSbmvbcOfHg5E7dw8II5T
         44cA==
X-Gm-Message-State: APuU4Z8+enAAN+Y7KNTIg7NZ3LlpdXQj3gKpettIKmMyOisw5JfP5W3h
	xOp5371OdsmlszGw0UuNCUOpVEGZ7nAHTt4SPXDjHk1XQT6NyXhejrCucDCBEQ==
X-Gm-Gg: AZFdTZd3hArFAX7gByujfMhLN/rXKjqjOKd8MONdwm1eRoB8/ID4Ycg3e3Mvw3nN6j1
	4KQURuB9i8avaOZr4+hU9seGQ8GkJ9lquiZ+rgW0YXIZVTJbzbqakqcUCoF4cdcZMMSxwBdYAGA
	T0UrlOAOdQfdfXA/xd5/PTa8a+HRuF8OEI+EyINS0t+lua/kUdTLyHG3XhosVHFFoaNOYZ3HbKX
	hr4lsybhfKzWrDhpQYWjX48aTQ5YLu6+q9pNGbh0EWkv3xuxkqexCOnuHsZrNCSA999b43+tp1D
	pwKFdi0oTVV/HaLZSL9xtfxhlhMU/n/y9GR2N6b7m8kun1np9Xq4qdaw2yy3lxaWufUEKv85+Dj
	GhHh4ojgCU8/GA+r3qIOpaWQ/dk9/GaZAt3dDCLPZgo0P2aB8/gtjAXnhTFL9q3rTPI+n5tKzP8
	yuh5NUOiqhaQQ2NGs3aEicao/jsK6w3bLrEIv2uvJ8uK0A4e+jB/6238hbUpUsY3gitOfnaJsH+
	jbJI5QQoBKBY5/iuChzox6aF10FkmF3D7QsWOM9W5sAvZ7lGhzOn+Dik8rlACM3p3/1j9ayNFmN
	09+gD9mc0LIvCJ3d/eRAFpA=
X-Received: by 2002:a05:7022:b1ce:10b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b614d92145mr2379606c88.10.1797001630978;
        Fri, 11 Dec 2026 07:07:10 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm6821264c88.1.2026.12.11.07.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:07:10 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Fri, 11 Dec 2026 12:07:04 -0300
Message-ID: <20261211150705.2915536-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same code as v4. The Fixes: tag now points at the commit that
introduced the remove order.

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

f56de278e8ec kept that order when moving to the new API.

Changes in v5:
  - Correct the Fixes: tag.

v4: https://lore.kernel.org/linux-usb/20261209014542.1358377-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

-- 
2.43.0

