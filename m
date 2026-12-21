Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874649;
	b=C9LO+IiHhVQcL/tG6oC+wskv2fR6MuvI5JOO1STAzQbMtFjYkv3rnWd+sK/VAu3o85NN
	 UrF8FVA5CoGsyAEHS75EAz7ZQs0ecs9elVaxo+IMtCAyeQQIUJMjDvH2ohVc9awj8eTqS
	 PhNrtyJRbbGxAJtrZ9oW6rXe4QbCfrHoRoDcyHv5O/JgDSOWaS+BQBKp8DWqv2lKJxfrO
	 UHH7d6GxoOKsnnjaMo9I/7+8Pl8V/DT9is6i2KDGEhu7x8JV0NOD85dOkWVirXeUBnAjp
	 EScgalt05wCewvW77YgrrurkIbPfK/K16sCwhp5pBw/ZLE3LWeHktH3dfEBtz76iFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874649;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=RUA69LbQs35zNk8b4jNuYUIRIb5ipyiO5fPEgm2I8vfj1dUDA5bQZ8sCbrf4oEqQzRLf
	 +YmnTynd3M8f9jVuE2MZtzE107zgQGuENxmc+89rx/K7O48ANKdXm0SNyiVMwkGkXWt4o
	 eqdTXg9vau5kLc6qxyd971TQxCLuunQN3SH/NrbI40l9PDcnBmUMqc/Y8bB0adPd2bwDx
	 0vuDksgVg3LUXNgp/PepolwkYjvE6pWLT3DI6KL2rnXbgF8NCNFBNXv7Lyd4RI2A3GkQi
	 JdaSnyce4HyLTSU8WgDCfXZGiELhinu8YWYQBMjt2i3Ky+IySBJ3CgcvhhhWC37P0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAB96137B92
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAB96137B92
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3418876f8f.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=2LBZvZI1F3yVIzpJ/4gU49YFIRIVriTvlcZQdlEaM0I7actFK4jpfYel02WNLD4aB+
         EyfaHM6lgGiWN/Z9M7Nt+Fzj1uCSK+dlURLKCxuhYppLDJYu+kgzCwKORjUVUJaF18ux
         D4fPOySR5y21FmWQGAumYHTKJqJNyNetgGGPgKwIFxMGP/+1aKLRxvrLdtO9R2TA+hw4
         pi9UdIuiBUA2jUXqChJr3IzmPV8Zuqp72FFJCt9twCMN6YOMlcD5n4n/OawN+p3RDuLT
         5W1Xk/DVv6sEkkWizKwS2lZNkJPp8OvgljO6baVwa26BCipQJfGwCz2XfFn/6vuFsisJ
         8dLw==
X-Forwarded-Encrypted: i=1; AL+hErFI3pCok4++BAHBoui0YFJJHIptW4iRMYNnbhMe3ZA/MbU3bpNRAsZlCB9+n0F0AsOuPwqf7kObYQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaNwA+WyV3dGSf5xb+rL4RYKg+2/dSxG8NyGmvxO2sggwTpphX
	nuCek28S9eCnRopuwAy0RnrZV8dnsjs228G86obzgLHSVuKqsSp10J1p
X-Gm-Gg: AZFdTZcFV6YRcfAVTilt6+REYMWVZUulKvkkrOFgdmFD9vAk1rkjBqinYssQogL49v5
	e1GtCmh1dSCDjYRd0Q/toAgPPKMkebc6Mzx03+QtgprX64oy6M4LFgvWF9OzmXm3qy28oaFJMa+
	qZ+AE5LtmDqP1gf0LD85esFdA3YTktw3XmzRPN73H8YE9rqJL2bLt36gTsfhbyPjovlzGox1qqF
	pnMPgficZ9SDga9qaGBrNeCCVHrYEpNR2eAxr108FCOGJpnVFVYGG6TJ3BR5+uhk+uXNiwRd529
	c+kqjhbrWqD6chIXfp0j9yuxE4TwO7FWfjQL/dLfqPEcOWqMYlMdiD9CgSlwgC+eqLuOCZFoasy
	CPIx2lVrt7IWqTFNHUOZDBcmzuHT8/iS25tXLZPQ2HccTgcPLAV8qsZy1fPYCC+IN1u3y8wVME+
	8C6d8Fze9S/4k10fjczAGRYO1/VQpNys0oqmyt1edS1G6aILnEqq4d3XJTUZkeJEbhMQkl7wvjY
	8loAdblF28P97delza02wGR/RBI4MAGruFr0kW6J4koPQ7chAcOQnVsVbe9IXrlzpiMhBz0W5qm
	KdRKS+EoDO9BUxg9HHxwuTzr8XtlAL7hDB520wWTD7Cf2Y1ArqZ1FGc02KKEh2/CzwQh5JzGhuT
	elBM8u8rOctJyUUtlmW6XSDm+Artcm272UJk/NrT9F/Mtm9AFRMtNMegDd6KLYi5u+3Y=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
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

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas
