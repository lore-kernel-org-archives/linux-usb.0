Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901361;
	b=QpM6mTaYx2Bvm+aASe+aJ8NZU5rXaTaP94OMLahZx2y5fOCMtV5udgUAi7Fo7KPVeqRS
	 QqijCEGo939pd1laQoNJ3mRkM+UE5uYrA4Yi6HQAvYd0I6db36//xOtHW3cgHfYPj8VNS
	 q17O/SJuT8DiYqCJ4DiIiRL1oEBD5bck0yMP9I1BmW4ui8A2GhuhT/dYJ6GOsC1MQStJN
	 fqyojdY2u7pITOZEspQhdWIodP1KxcU9z/JZZTR/Ob1YwTX6N9IxYNyZ8oBmFk38piDhT
	 o3Xq3Xp56wNU/4wlHX21DzHBmwoZGIh/W4afMoP2Vy6el7DIMkZln6gFXIcTJ30AOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
	b=SwGrcM0lX2XA/+EeeXZzL9NBvYhxw5pBAD3P20g5xYdbMtx/ZP1cjJaAzph2/+jaSbuE
	 8OKP4/f5xZ5xC5ast19K5hIBisRRPpWOwMSwcDYtDTGfvVi+5V6MnlbzAHtnQxGLCIva6
	 0a3Fo5Xq0mkz9+jMYQ0sqBXr8kCXQ7pNZkS7bZHoOPIBbI0kT1FiDeENE0lc2PJryJwqq
	 QlYtipsSvDomChE2lcw36cXS78WJTkatBWbZYUbjRCFobT0AJCDMyjZbm02vAOhuKhmr9
	 5NrlyscXsV96SnFDB15mhaW3JRiV28qzO1ltcVltAMVg7MZivWy0zsn3+yLT6bjYOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9pgafwk;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E31E606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E31E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9pgafwk
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso947784eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 03:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901360; x=1797506160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=W9pgafwkH2znThGyegGEqa1MV0X9OZEl4o+wAIKMjEJbHfv4Iew8/PYqlZVl2vWsQ+
         S8jQ2htsLMQA0wJECimV/T6t6WdFMHPRRS6Xf7PcwBj9+OruzNE6s6brYdmfAHSqVQRM
         5MP5war7CVFbpED8nJSLiEkiH1seGmCaNKfwvqLh3cHTV6DKqV3P6nNM5kcW3yxQDBX/
         V4hk9ax4cdRTYuzfPWMkhBVDlFRi1/t4QG4qPeVlddrSSa9HCyH5wZ/g5JsZdyOGX+QW
         2n3Fpl5U1nGmx4LKDXKXSCyYUiAttKjkFbxICm+f927zq6vmGchkxDvdv9m9ljm0t0qC
         qinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901360; x=1797506160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=Ny3gQMaP4FuassOJUkhEqF4YBJzGYw5ZmE5SguN7jbLk78wJbezU7Qm0kiM/g340B2
         8009v3UMY1MevsG1cdpEdX/wDv7/07zA7AE+rr/VXPsLPKNoAnEeEpSHASMpzH8N2E/R
         cIA3qAel6vMrNN9Bgwtlw5B0/Kwwa6Ji4Qg5MDVWy7K4/g55qs8fo9ttpJ1K3lXXtKkU
         sRpPBm5q5mQNZsSuUQjQZWD9JlXkacqp38c7RWFIDy9QKQzm/qUnwu4JlypmvxKbFPlK
         vkdzYn1iG87gPIXW0NUfGDKrA+yLLcP/n9dy4cF1XYR/ohH+qJ7MnBCDZ5R9oPLoaBEk
         3h+A==
X-Forwarded-Encrypted: i=1; AL+hErF8DHitJWQQTkp7ukZX3SfnEaFz5lx81KsooAP4zdN3bxyM76ECK29JdryTt6Fh6oM0cTagvrCvgyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEelLv92bN/iVmqG5oXk8pLFgU/qe4CtlEPbf5ckaZWXWrb/Nm
	nxKXZu5T3L82SfcxrPeoI33xq7Ijv5nzVYZfz+WhaChso5oQwx+Ge5OJ
X-Gm-Gg: AZFdTZdTfDStxI90OpatobxpMm1ac8C++xKwrh3ov5CyugynxU7xLViq25UDjTDVpHl
	JnAGg5pLozCv6u/YGZ4e5keI3Grg0L2Ud4gO7+RB7V7C7xHirKyNka5zim58t13DEaZSd2Z40rC
	HwQjs4aaOrTBxDLEiNeEazz7dExlSbVRbaSHIzY4CSXfwAY/oPJxYD350PE4X4WthkRHw01MWeo
	CBtTEDzT+6yUS7bGz8dw/8nFcMqXeldTFqvQvUOtK7VtB2eGQcSemm+611qL+FRNOmYuELw5rVH
	ZdyWgmM1TzbatyhGLF7EF4kR0RPtjfg2Rp/5n1WpzqLqxQ9Gt8Bq9h0MmdGQHm/Llxrs/HIsI6T
	sUfLD7ls0PWp5QVIC4OFeEsTdDh8iC4RRab95R3XwqOf6mN5500BznJs6fx/dByJjXhjoZs7kTv
	qGSR1YAQZggnwesrIHLyBF89wxPZrXRN7DGscry8oByzvZYE5d6i6T9ePtIWNxc8eL3gijCSEFv
	xDee0BX+skjdKH8UGxW3LWCVpxJV9NYHEa96ZLuComZ3P27QKE/R1Dd1jbUFJ62BCNOz6YHJgM5
	i8vL4ob+nolnNlXRj8sttE+SKcqxmauknujnjNTFgypmgsTUFAgD0yzA4AU61Hl0mErwt8afw+P
	ukOcMIxDwo5PIJO+RNPycWsfe+CsY3cMwoARPg7o75gEXGefX
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr3500748eec.11.1796901360005;
        Thu, 10 Dec 2026 03:16:00 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm17449177eec.25.2026.12.10.03.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:15:59 -0800 (PST)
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
Date: Thu, 10 Dec 2026 08:15:41 -0300
Message-ID: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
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

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

As I said in my reply to Krzysztof, I've prepared a v4 of the
binding without the D1 fallback. This compatible is already what it
needs, so please don't add the fallback I asked for earlier. The
three clocks are fine as they are.

I checked the A7Z and A7S DTBs against the revised USB PHY binding,
on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
This was a host check only.

The bus clock part of the binding follows your 1/9 and is
unchanged, so I've kept your Co-developed-by and Signed-off-by.

Separately, dtc warns about the four EHCI/OHCI nodes when building
the DTBs:

> +			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;

    Warning (interrupts_property): size is (16), expected multiple of 12

They have four interrupt cells, while the GIC has
#interrupt-cells = <3>. Could you check them?

Thanks,
Vinicius
