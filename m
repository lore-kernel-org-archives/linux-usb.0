Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875411;
	b=UK0wQ6HZPFJ0axeuMY0YOfmS8chr4Ti07ez6Wd3Mvz0OzDPff/ms7Tl2uBqYOEO3XnML
	 lUEGRpy8SIT5aIIctf8WW09PHzZbFuFOTFCcuUsCFrfjDDme9Uk6/5ycCsg+1fOscGFrz
	 xAKKbcq8Tm5z3uG1wlC4re4mrHxSNsnH8uHMZHaL0r3sIAKkfzAoxPmd9+lez8nhFCt0e
	 L48xj3Z9SiZABRWaxW4xtT6VSE4P047vsGeys0Vak5n3PVh9LybjuNTfNqRjHxuUb0Ckv
	 pUZaQPMipzBbKB+cFlrKDR/tVyLl4wJ9jGZR0WuxPUmHRetgWkDE4gRe6n3a0L18MvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875411;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=wxpTHJhvKpgLLIM42PHPire3SnJvyUj2P9QYWbdvXXQUhnEf2PfPlhLnUkrBD+8ywYUH
	 9End46xz4kVV9eu5hVX3ffZxZHWKXYq813a9opf4ifWR5JvoB10LKNYmX9h9uRkPeCoxV
	 xqIEwlhHuTnzLpcsA9uW+5v8Oz/smO9sz4K8oyXlk28QDx1xaXWkdCoqeTrnw+L6h20hb
	 QLTp6yXz9GR4pALYjLQ6D4s1shHurKsT883TjXlebPc1h9bgKffO9f5h3098jf1EmbCBM
	 NeT1RYDGmHM9lAVMSFiCbKyOMHmY0GZb78tECOsLbjkNxms1VmsAPbjFb8rP2qEWjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73751608EBFD
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73751608EBFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so305985e9.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=rpFY17U2nsVjht+VA2q9Udu39EsGN+t91JZKllrnhlCRktd4SzFxOoZEUa52KBdPZn
         /8rxs6cMV/GItPc1wxYcHrN+gTL07xJP9ccUBLdsk6kBBE+E1XQPwA1y3amPbO7fp4HS
         cUTt3yYC9slgorrDrb71OubvZWlSrILFqWJRostzxcCDwahVkmYPEzok3mTInEJvszm0
         nWkrbIv+6XsJjftC95YaXSeE6D5KOYEpVNSNEkCtz/retwhCAQC5FCbyyhFQQvis4jnL
         oa1slkoeTO9QzeAFMILNvnXIZrLPG6mIn/ERFUzysHyO8axtJm1MXCrKBBPrPTWXzGon
         nm1Q==
X-Forwarded-Encrypted: i=1; AL+hErEvM3BQ3B6CapWnP55NzLFHFzTiAm5QIexT3zqrtUZHX3iqKRncJGIDyI0u30c34BepWh7FgEJ5VuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo3tr/YyzO6gwHBZkofjw0ahPL9y0jElPejbz/tznB9J6Q+Sj+
	5YgZv2MH3Ba7vYgvQaLUFzL1PbiAgGIWu1QmnkHGaVepvC8ts9mDhTPZ
X-Gm-Gg: AZFdTZdotQ2e0ZhihykM33aAUmGFnPCDMX/r2w3wrFGoJVfolg7nHZ+rlqofPLb8NvG
	6Q0hZ7kVHOXQLKn4QffYbznTcF9YqflhowsdKSZQfbBU9W9U8DoZdwCj4cDwgyQn9nTRewxTglt
	rIHda/vTvEBgC8iv8PX/ebhdKLxZO15dEpRcjaezGyWwakHnGzsoYEKQ8twLUlbuRY8+blQbf/l
	YsNotJub9rBj3lXNR/Olsga8lvnZyVnC7jlEz5buf9zlpQm65ejxMIrR5xjuZeZ5yAFeBt3FI2R
	lnAYaScQsah2us54VlJGQYlFcsi41Zvfct2wRstc74wJZ8fmfrIQNEePjB6FaVwJ1JVWurpMW3D
	4ai3xKlKm9rxv52P4Zp03hzm+QARWV4o2/NRXm/GIXunMUpbt5Y4wRa7qkvk6HyjMxrSsHJcLbQ
	uXBleBkd5J4LAx0dIFV569f25WXvNeQ4WhowPe+J5Crlk3pCs20hxbJc+2kpUlWNi3sM0NJrR42
	f3VewnTwlIeVJQmsAqnZpVEpgz3FrfdaAkWufiiRDeI0nQZshbwRqz1oqp1DMojzT6NWHNR6Y8f
	az1cVkGJJCIJXs93N7jzo+KdF3SugKTjozyGh6hSkl1iZIIgy9isO9uDaSgXiIERYi7MsZCiyIi
	9HBLg/sh3wIHPpcg+g4vcpw63f/qmBfzhW5ZGLCynrGZ/hQ==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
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
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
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
