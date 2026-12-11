Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987359;
	b=wGynkRsTZ/0fJnmQTIxwg9sLgXd4oGzZ0EGsr8/VQX8zQ4nBeC4BZezjjqu4qEPtV7t2
	 dRvUg4/+hqtc0ASVs7cYbXzn+H9k6tLBCdBShBSZMzzO5fAOp1w0zs+Qf2Gh9+eo3E8Gc
	 7fAIRi3aDfM2fUXpLcfsMU/Yt6jxNaGDbqATnjUuiNtFPYYorOI6cZEboeWeKN85nJny4
	 fnc50WjKH3zDJq8RPaq7DBVv8LqT7nuehyVSDDYmbBHsfkfmJ2l08pFLXp8TLXtww+7Ee
	 UF9guIvtmE3gYUnhXE7C7S5YUtqWc39inf9PVVhbHWCCCUxNqUO4CxeM40OyvoDQiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
	b=nuLWFKNpX5cO6xul/B943iEo8KaIfsME0/uSsDgUomRJFf+bMXP8y2snXr/xs+dKVZCE
	 DMlNycQ6z+tCHSgJcV6SAo73vFkCvezIHtAn3hPV6q5N2q/SZcxnn+SVAOifHVTNAQ8fv
	 OPvbcVlrwbJeBhOtBK79EjZGgUDoN3CUFlSZVi6CsjXw489u5WFZYRmooyIDhZpVfvFkD
	 8MKW7DFyDU0L/Htq7bVroE34uFXNrgJS/yDH1Pjpu42SPcB1sUgvxUKSN27VpRXvewcwE
	 pCerzZL4syhKOFvcCz1GtHQRC52VxJa1H7X182rqacFSwmNbc8G9/dm2VzxJtwlBbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmsF6sa7;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A88606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 11:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A88606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmsF6sa7
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso978159eec.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987358; x=1797592158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=PmsF6sa7ksI/x1l/1I5fbrOaeYgeCwm5bgp040Yqc0l4LnGUZf38to5AAQvF8zYCMh
         D6r5G0WP/tPkAi2rYM+lI3BPAJibxHpV7CtFdgUQ8ZxObsbtVEQ5m+dcxj+ee1jpz60b
         VPVCdG3vjKei+cBQ0C/NO4rGki8Va1s4RVzCXCPQMOwq5c9gTjz/Tg+ka3bAfbOzZxTJ
         e+B7Gz3lxDN1bAGc6fM9bo0IfIdz3RrwhyeQXC7TVmUU2tTH6tCCiRj4ktC0LulS7dEC
         TfLHhjn2Xj+uP+vB328qoKCBujexyUv2f9+M98Si0bIqC0NukcFpMHR35JIbVqveX/9z
         GRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987358; x=1797592158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=wxz2YZKk32Y8WkUN4fp73sHgIBhgKsGzMKDzMbs9O4/mSVsRVhDvuqjW8voeYXiy0B
         NsfnyQGbsEEG5szCt/MSeKWxTdDYWiUXMWgYFO/lDdsEo6zYbHO8i9LYyDiXg/D1DWKB
         Vaisa3lE8qBZqZmf6sgg7KhgXpxoI1OBWF9tucJbac6uCAK5jHAUjBK5SIRSIP6M2glW
         bdpZyvrK56V5QkcLu3zLVlEKzXpgUig9TDXM6bLNzRQr83lT4DTxGTD8GKwf0hS9hvHU
         0oAHHEy21GsqViPN/CcibNMqZN3LcDSFcHYugLWKDgHahtT7RKmMW6qXRFhOIX3wm/Gw
         xMAg==
X-Forwarded-Encrypted: i=1; AL+hErGbpuNSB/1aHLUABOj1S/g0fn06o/dGc5NLwi3j55hKv2uYVOle2XVvg/O9jI3FdTyPbow7TcSEliQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfOLvda8OboyKMj/1KZn6vG8tbzLC36BsYRb1pmgTc/WaoeWWq
	PVhVd4YigaPwHYgqpW6KitGvQEH0yjIntKX11mpR7yaRbCfy3n2P2/8j
X-Gm-Gg: AZFdTZeJ7kAcUptsYeyZ0uenmNjG2F0/fxOE4GvNI6/RR3xyWOjf6CGQggV5I1J0BD7
	WD5rgb5X7wKVWW2oDTlu1DQ436bPr/kQrOl5fT35oB0ALmrgUBMb31h9VZi3afrrxluVRtnrr0x
	R9yBl/Tp/4nZldhNcGJ8Uxdinw6Jjgm0bDxzuQFamrJ7CRh3LyVOTG7xNcKRfvJLPqo7cTfjwv7
	bovXLze5Ks3efBVCBl7ZfMB0J/c6tz9KrzfqQoxjvKQgN+CntqlT6xJpYXWRSL5JC6ttVx/SCyG
	iLLWPN3gqiCL/VPxBuxK4tYXdWuQXQecQhIbr/oKt7toGOTo5XGBMLeaUegLQP4riWWv+6f0/Vg
	C98W6I46ttDE1qfafjvUN1Zhz4uxgyP3NaLHpXIutlqM2bhgcljkK3/n5UY0FkArLR9K1LTlHMf
	0MsL8bMrEKR/mwH0Bw4IF5VEXQnYV9Vx1OsmZFsMr4oDbP+mCwLfgjFpqJdsH79OAqJDmiYqHEQ
	Ma0QAaDCjkMv8JdLxI7ikzWhBRHvdZvfM0lvyRkYpqnmjwLIifxpS8rCu/C06jvjMuk33ZkC5lS
	80/wrogwwyDTDF4uGAmrJpuH7vWHYhauuxOiVFqlk2Y8oChf6UAZl5Ha/LWfXGtZvbyIkuHLnbX
	I5meHwUhslptPYapowCzHMPgeUJMhP8myJANZGVi/qLJWG62H
X-Received: by 2002:a05:7300:6ca8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389e36aeff1mr1924423eec.38.1796987358272;
        Fri, 11 Dec 2026 03:09:18 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:2ed2:6e68:e959:a3ff])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm4784494eec.4.2026.12.11.03.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:09:17 -0800 (PST)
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
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Fri, 11 Dec 2026 08:09:02 -0300
Message-ID: <20261211110903.39412-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org> <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com> <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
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

On Fri, Dec 11, 2026 at 09:17:38PM +1100, Alastair D'Silva wrote:
> Thanks, I have rebased v3 onto your v4 PHY series and kept the
> standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
> clocks.

Thanks for the rebase, and sorry for the noise. I was testing
against Enzo's v3, which still used three interrupt cells.
Good to know v7 passes without warnings.

Thanks,
Vinicius
