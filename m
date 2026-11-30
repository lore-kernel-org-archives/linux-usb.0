Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037868;
	b=Qa+hqW5KmwDoWwyqgROswKAnRGjjzlsJH6kiRpbM9FLd4t51HqoQGPrWXN8aaEZ6Nwzs
	 48uY60sh6i4cmQQ3DH1ETVS7XiE0O+pxFw/lDx4nhxoDxkwlX0C72cqykQ40pGzJdNt5C
	 raFEEpnZIPf0s7kYPO2ufCeeAleOjZX/oLIt6tDxtM/4qQRNKyPdA/fJ3LSGVQX2gpY+c
	 tG7jF1+/PClLhNAVyeNNAUU67QSoObmrBfxLMAM9vdwBcjBB5tc5xHwvF5QqypRBTRegM
	 CC4iwVVXXFGfr5NlcmojvitvOH08yYsRl7iIXxTncMJdxdVjdPfqYOvCKxPp//dxldQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
	b=rMvDu1FOKZrlwyCBoUdQufWUBLDRGvGgkaLwihelBxp48PCsniqWMsAifcK2F2C+VoHN
	 7XkH/5ZDH8yhgbloDEsFwosMRFI6Wyd2PF7MYmtVlhdvjURL9tTA/YekwOhRqaaKNqHuK
	 nZhI6ZE9x+EDFt76SHtIKd56B0HpJDuXpcGrq9l60XhtChfyPoBV8GVFd3PgIT075BtiM
	 qwgUoxBsp6KvmKj4lWo4p9A7pwna6DqOBi/Ow1n7ATad+8mSOSwZT5K35oFxuzU+Ms3JJ
	 OfnSJU/NtoQNthSb8/8HMEsYmvHZG1tTfdTwaFpwJu4glz6YFrMTEH9wZczl1o5+Rzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5ODd73Z;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FC7606A320
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 11:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FC7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5ODd73Z
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso5753809e0c.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 03:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037867; x=1796642667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=k5ODd73ZsVeVa3TCoweimz9ft+vrxxaHRaIzYY7Qg/MlIEdPTMJdMeF5u5eXBl6D5T
         ++no0zmv9v3IfkDF1ZYhhs42d4It1if3AVR5P4JM3ij0YjCTzSz+ayZHxRqgY5L9Uj+j
         SvaCGUoDO63rPjwHcrxnAq93jX8JiBox3QN2lecBQPdwKaee5d4+ha/1CxpDhPcNgHPy
         8lQ1Lb/Pf723lgkO7sNY+bTH+WWYyP6a6X75DzAezYBBXZucqLwCmCrwaC3yx55GrmDd
         gIpE3QkcOpkgnoocQzNea7gvatZG49F3t/swqTjiPD8lY2AkI1LW2ZNbyfqiUBPYuGOZ
         YCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037867; x=1796642667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=kdqtXKVOOFjBeo0fsy0K7dYhTS70DSR9lQwuPGmBxIqtcy/pBWQDc+kNONL90Zzuy+
         KTdfYnx8W28uIpkvblGl4nE4KG2FwO0bzZb7i943/qartnsnzj+tMzpXp82qaTO79EPK
         bxZDJXM5jTR+EekPSGc0JcJi7lc6wYIvzAbRsLwUzgAxTlUW7k3m4cd3EzsLiRGsikfs
         jIcLfi+rLS6jdfUI0xa2B8HxtyOKgfI3YlDM29jrI76NtBu39CPCKWkp0vNbSJoEwpwe
         pukLJcq8g+uY3oi3GDELOfJhCnqfBNdcYFS7l6BRqaeP7GGh1ctjO+9IDR+ol465oKHz
         BaJg==
X-Forwarded-Encrypted: i=1; AL+hErHCbfMK+rDmOczBd8S2uLD0bDdkPh1jgyUP139ouMoBOa2o/HGnxP/dy1Qv7P7lq0xzshecnp721D4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+92bvGsOPRYvS0eXoHTFmY1LDazt7Ablj0afQzztwMVyiS7mPY
	YieOahizsoTI3D+R0QnZOKB7Djg8xjRjHxVqe7ykdj5RL0dZQqYrWVy/
X-Gm-Gg: AZFdTZeZvqLzYuVbzyWyf/AR747qvaNBP0oM/YzIralBYnRlZChX6kk8gJF3s2nAowB
	//KRdceK68IPnfY4HfTQQo26qhZM1EY4B/nmtyhiI8nutZ9sYFKu9CSZvkGEijYSqyLHwkNA2kN
	SkgxBbQPB23rXK7Quz+mTd7auWP4vECpdVzxYemWVjUCdkxo3OwjSrgySE+e9nxR+MB9ULh1aVG
	OlLweKMpBiHX6yxp0IKSg/DpP0Dav6zVo3Z1OMmV4XBFo2FqU8o57k0PbYvRiqKb7PO5WBUgNUz
	bIh1skOIy2Qk6JPF8y3LXXm2DjWGyqOSlVBoCbJMxhNpDkZjFzivskMKjV6tnu3hx4X5V1BU1bS
	NRH0Kv6SFecsKWcjtMloA6hogUTFtlGvxlEZYHffhkV9FM0dXfoqWT2Hjv6cZ0aTzdsnTL9mHZR
	Br2fnBCmQxzdcnkumRjltXA2VIWPJHRj3VARISf2JHsWqlZtleRM5LByzD7Aoh7FUob4Dgde75/
	a4xwHfZ0RX8DXibnLL1agilzlu7PoCin8LmtfwAake3MQLbtmN4OoyCZXOZ5KiBOMuCLaKg4876
	+Fbtef/9vYyyPkU5KigVuwkxmhWufY+JbXV9bgJ/fHiy+5skZrOTD6fMZFW8fsxM7XpgGPWEwgB
	Ay+uvASDfwDPeF9RYDUS6mSz3YeGqE9EN5DhiGlESJpYahgYwcVSKPvLnYinwa6mQBOaMwQ==
X-Received: by 2002:a05:6122:4d08:b0:5ea:a1ad:6376 with SMTP id 71dfb90a1353d-5ee8adf13e9mr21512136e0c.1.1796037866718;
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b6641d6sm32480880e0c.17.2026.11.30.03.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon, 30 Nov 2026 08:24:08 -0300
Message-ID: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-2-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org>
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

Hi Alastair,

On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> to the two PHY reference clocks.

My A733 PHY binding v2 [1] already adds this compatible with the D1
fallback, and Krzysztof acked it. Your patch adds the same compatible
without the fallback and requires a third clock.

On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
left enabled by firmware, so this doesn't establish that the clock
is unnecessary.

Is there a manual reference or a test showing that the PHY needs
this clock explicitly? Could we keep the D1 fallback when combining
the binding changes, if it's still appropriate?

[1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
