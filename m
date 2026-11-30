Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037953;
	b=y14+U10bJy2YNnzVmOj/hfWJgyI9aWFhUqYD9IUGQrozu1jhNwI08UjBEUnn8EqCyhHs
	 kmSVs97/09QwFb6jof+nxuh/B87NWwrto+ZxwBJrRYNi0Fp/U0W7e8CugJxb2p1MHVtIa
	 0vtJAPQpDYzi4sYX5L3Y7LKSwHqGENdqGn0eyjFLPftgyX3vpNd4yqbH8pogH87JHj+jl
	 VhLtfLg9dVd/S3SBGBKE/N1YFJ58i6tWQ13zscinhyFCddI+TH1a9h7lgkTpNx8TJ8oQE
	 tWAobdAmRFR1PqxqEtUdt6G1JJPEHy2JXow2BEPtOytUPO6/omeJ/t4Q0/SvYqF4xAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
	b=SoBZpp2KcMG0nBESUkSrXFKC+/Mg8Qq+0RrPU0B21WAtforjsDMVTIAm8SulYDxHCLAY
	 abLTyjI7GP7ZD422QhllJctzCiKicsVtE4vSxUJWTzU6u2oaiWFG+E4IESO9OdCJ/JN4W
	 mRnbtsUMYB+fsYmN+WWeH+7rUtwG+vfx0RG0gl1z/SwjsKIsNP/cr+1VcNY3WK3JAR2gN
	 RMxypv51I80H07PETQxboKfBLeHws5eRqGm7ZXIsFUSVc00VHP5QoI0Jd3Ls5J4K2aEo3
	 BhO9xIGBFpTU2BsFpUTZG2pQp0z9fu+I3CP32NBQ8NO4UoEWI/XG5tRfPkzPwvWyWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcLnFkNj;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFBB606A329
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 11:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcLnFkNj
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-74ab99038afso6652682137.3
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 03:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037952; x=1796642752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=dcLnFkNj0eLKS9geCK1nryXPtBDWIqKCz4b0fXhqOaaLa9Gjpc/vEHrfqxOZpqqsek
         e+m9Bma31oFfngooTPpJtiBmdkZgA0n7HSu44uCeif7XDv/dQlrqOnpyC8k5UmE60A8v
         T281eHvEtS8RlXNol2+NE2sL027Uyw6jsN5k0cu4pQwx8XU/aDqUBb5EEVwb6EDWR3PE
         HOe7xkXXYnLMVAOe45RvgkbLtyA41JorgVK7lPoPCu7khZU69oIBrrjqXa9s6hXwEUwK
         SGL/1LtWwzGJ10aDc/Ea8pWkLYkCVbUB3Nrdc1p0cKLmLPfEx1E4gvPw4nFLtxJailvY
         lGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037952; x=1796642752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=vGH9Uf84b7dWgY3SoIPAjPpdPiQZjLcPJFFDvQvfxCxlGcX6aYWhxbs5ONcMMrAL9r
         60wkV4r9uwG61cDbeaw2H3n4AVEmOxxiDT+VkvhRzxLFBUhQXPDjP1wFWlI4clHY0Yv5
         ihhDyvFNddWQ5LCAhhhdilEIvLyXIBk0Ao1rNv18fDGq4sPMpmLCLQvI0Xyy4CnVoDdZ
         tL0HG9GO7L/BEYzdFWqoyR5TeNDKcM1ttF7TTSnGwyTMNjoYdVp0LNYykkA6/6D6zx7j
         yO65ASx9oE+R013YNgS+y4lYvFkc70BT6U0szsd3J3L/sdBVN8aBnX7EvfyrjHN1DX87
         U6Ng==
X-Forwarded-Encrypted: i=1; AL+hErGgK7y3OZGrCFjAjScsRPZTXrhiiG/JN5fOWphBhp7lQVi7a8Iro4Hc5seNbIA5796T09SmOOeUE3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V3Fv9IJIzuw3nXBaUrCy1ayULnAY00r4Tm9q7B2nQLIEfeAxT
	pZuoTS6U0w9W83lkmheAsrwf/amJ8h4eon6hfl0E9KIhod44SyxYdoxi
X-Gm-Gg: AZFdTZcODMPZPruO9kbMCOVF/Ay2tTO/W0pzqOHpgXnFA9V3T4+Xo+5JATJaAeLNqsW
	uYp0a+Kf6yLU3HoXaSE7nlzyObv76cUMqERr8/e01OtFwCfyQBZGidVOc6sgmc6BV+TMc37NaZ/
	OLHz4UzSZUz9X30TalopHAgLQU3vm0XiMGEO95MxO1ts7e2bjdSKY3xJhfTvnB0VwfdiSuYFBg6
	0AhYaI79Fzgv/L/DyMPgESJk7fdaTHL64e/jvojcLMkE79nwu7y9p32XsL7KDLC5my5p9hc99rC
	Hs3BuO5ZdKcSsXzRg/qYitgD8a8oR3DY7GRvZEFWTUTtXp8+qEE39dvgKyhOKepixetuKkKg5Lx
	MITyzMDHrrf4cpVyHbnDxYKJ0K8ToIBQhnPD1cjeXKQd1llgTHqeHAHQU96egDSivU5KrTE3UMl
	R5VGYXekpA6ImV5Fq7pKmICLON4mmR3Kw0bgCYlP8sz90lXvMohSr56gbvVBZDDqTY4+/RYkDmf
	0wXfWKpHg+jzJtM12t0C4WZq9JasA18rGfLW5ACNWySlhTWVskZdzpiM8VghwVH2f73iqpJEYzm
	3J/W+pIBJXUAKv+Ggz4AHv3Fy0+K6xqlGwB0VNnfsWmevv0HvhE7xJzktq/Gq5Q8soEizX9f2kO
	3Z6HZmLleG3X9FUCgt7V6Lyjs6Z2JMNYBorsl/ORyGsJ9WBzB
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr20346647137.14.1796037951855;
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm33582313241.11.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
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
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733 support
Date: Mon, 30 Nov 2026 08:25:37 -0300
Message-ID: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-5-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-5-alastair@d-silva.org>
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

On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 out
> of reset and SIDDQ while any PHY is active.

This overlaps with my A733 USB PHY v2 [1], which adds the same
compatible and of_match entry.

My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
doesn't include that early clear.

On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
warm boots with a separate local PHY tuning change, and 1/31 without
it. The early clear had no failures in 60 warm and 10 cold boots.
I haven't established why the order matters, and the comparison
within the interleaved run wasn't conclusive.

My driver patch has Manivannan's Reviewed-by, and the binding has
Krzysztof's Acked-by.

Would it make sense to base your changes on my v2 and keep both the
early SIDDQ clear and your PHY0 handling? I can test the combined
code on my A7Z.

[1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
