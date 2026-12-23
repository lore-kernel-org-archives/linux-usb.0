Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026578;
	b=wauBvkOm1PXK6ZNiX1h7AOrXFkB8ALW38wKAtCQyF6MV4+yLh6+4D5cOevYqNTKVyF+F
	 l3QPiyhPAcmd4UFEqkeQO5tLmIX06+t3Yev0Mw0awvVvplOYf0G+vCsfB1S0qXHMhSQuc
	 lGMcEbqFOfqYQ1A/K9OD7Upn2Kgqqf+B4jAPkWumV24dSxt2wevjWIrrVhMR38sZtTXNk
	 3rxv9LsG3AB/YSMKDEA3uYKxp7+lE35mLnZ+0t+BL/0l0Fw/iBHdQrCC4Eg5jZzgRGA3E
	 wM5sF+vEVBL+w1Jkw8as9ueFtAjckDWK9WkSv8EdCW2AHyv8vPHF+li1d/i/3yiNncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
	b=gjVUtlGSrBHSlx82T7RE9pTbAngyMVmps1KG3ETZepQfxyvUmtG8nuS0a5upZ4SCtFeh
	 K4YLMssF2mwxAkzSPSShTUd2WPyJstuzm4IOy6bX3Vv5FUOVAO5VBr5yqRlMZVcSw1cQ/
	 FxuhUpYqZARsyO9rHDaXnFqOpZza1HejGaT38iXc9RruLKtvM3vwnWUyGmrBtxlAoCqll
	 e5IIvv8vetiKHSCgjrJVIiMhxwNQGMkrV4acDzLhyCwtYaXCJdV35Ps1y8RIWNgLGeW3B
	 QIsjNZShK30xzSWSMnzG0mmY3fXwnMMjgTRLxg2KodOS3Wc1B6qWBO0b4IbpDZegdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB77606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1159255f8f.0
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026576; x=1798631376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=Ebe5OjzMr8w/GQPyqOMteYB27Ii2i32ATA+07smSHMbCPQ7NRLKZbzi1SUOUJW1GAL
         unAZRl5DAmR6eCpCds5iB3CB7EdYmzmoVU9HY7G05ClEh9ybViZw+mshbqyoR+zepUbv
         EcIQgDp8PiAk2bfqA7Fu82nHbU+sta3J9nSXhh7nHdIHqyABwKQG1iAadKSPFezOsoGk
         lpKve9ILsr6/Vu6a6du2X9PsppnQIDZ5EgZaO5e9X69sngcvXjPjq9eIh0uGatO1h3ni
         moKOxjD17lUWNc+3gmdfAl+MUZcxaUb6AQpY1UbyW4FOB3+dzHpspz0UyawqK29iotTC
         D+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026576; x=1798631376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=S4fJyieul84+/wlOx6hMSP6UtTrwn4HHyizMSI/eA4oGJAYmLlcKY/aDMmOM46r/VS
         UerfkV6CCHtUvXPwVo1VVLOzkuNUZ1QZfZKjbX+IyMrgJg58xk5lUPU94Csr1gdHt3Yu
         o1q7Vj6yPM3/94sXPCSPn0HoWvGwVU9TGp9rD4rqOToXyXRc0yxv6cncnyir806E8q6L
         CahEZZxh2Twl5sDvn9u0UPxaoUh1wKFl8hvagitBv5OsrQf71HzEaRLY+6h2q/U4WQUH
         ky5APhHDAwZUVV+hPGZaxULth9dRIn6vecWowg0snbeZG6Ir4wZpbfyI67d73KvkjEDk
         S7gg==
X-Forwarded-Encrypted: i=1; AL+hErE4UzrPuTcNxfKfn52W4gzC/3U9KPSa2NAvnDvQrelW3zcvPGEUEO7MDzBefWdCrslJLufLXwH6zl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3/mKuwKkJuKleTn9TgfdJ/9TMFe7P9vsH3jv9xIG2vXQB49l7
	LD6Z2x5vg9Na+mEoguS3OfQthMnuje8VMGs8L1OiT/uEul4PCC2wuXy4
X-Gm-Gg: AZFdTZcW28AFGxv77jGO7oqfn8zpMnmLxbqv7t7iUaSj84LeIe9joTTbgh2wwVzxkvY
	1qB++TshBB1UKIcRRLMrz8uV1MRoPhiFH5o4Fk7AuxxordspraOudo2kMNxQPlePIqFRZLlvlR2
	evsfWzSIeDbG7OQyVPPncTk/X+uXQhsJuT//tbbPCNEUBYOHCEGXUPtL4cckJI8d55Nln7BxizP
	qj2cTC1n1FTDKxLggMhoxOUyUXbd2ZmYySti441e3T0UpmNW/1AMapTXxTJyUXNqmM4Iku3lqr1
	yCrH4MUM/8HIrSResDV2QlI4c/i7T7+JC5I8AOOu049XBGxbqGXZ09nl+1lW/4LlJ3MxvKppXed
	QWZSI1raBwYLXqBhkF0etyEmgYAVaDDMwwIHsGk/JIia9s+cUuC4bXWYRFJtgn4lbezrceiIFuO
	ysQnqh6YbHPHpHv/ZiyY0ftnSlMpKtHUG8o3wzI8B1WE9FysJce7G6rVy2TEAWUEjBiZO9Baaif
	OpLiaUZw2mXNC19ssXOGHHa6XNTqhF2ROX7rKZ8zr/jbqQZDCiiBObcjPf+yNX5Y+udnVrKzX/n
	mmQxn3koL5KTnEqPo4eTh1uadmRRtsN/JEh0DawyH8jE/1fueIwfqh/wpkfOBSOjqifflmb91Cq
	7cREjf65hTaxZCupdXH8=
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4f00af241damr7288030f8f.10.1798026576380;
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm10881871f8f.13.2026.12.23.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:24 +0200
Message-ID: <cover.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The UCSI connector work and the delayed partner tasks can program the
Type-C switches, muxes and retimers. Both run on workqueues that are not
frozen, so when they are queued right before suspend they can run after
the I2C controller of such a device was suspended. Mingxuan Guo saw this
kind of access on SM8475 with an FSA4480 [1], and suggested freezable
workqueues.

- Patch 1 lets ucsi_unregister_port() finish while the workqueue is
  frozen.
- Patch 2 makes both workqueues freezable.

ucsi->work and ucsi->resume_work, and the work of the DisplayPort and
Thunderbolt altmode drivers, still run on workqueues that are not
frozen.

The series applies on top of the pmic_glink series [2], which holds back
the notifications that arrive during suspend.

Tested on OnePlus Pad 3 (SM8750, s2idle only) on a 7.4-rc6 based tree
with [2] and debug hooks that queue the work right before the devices are
suspended, 2x each:
- Connector work and partner tasks: without the series they run while
  the devices are being suspended, with it only after resume.
- Unregistering and registering the connectors at that point: without
  patch 1 (but with patch 2) it is stuck until the hook gives up after
  8 s, with it the unregister takes 12-19 ms.
- ucsi_suspend() and ucsi_resume() with connector work pending: before,
  later connector changes were ignored, now they are handled.
- Unplugging and plugging in the cable during suspend: the system woke
  up and the partner and the charger state were right.

I could not reproduce the I2C access itself; this device did not show it.
ucsi_glink does not call ucsi_suspend(), so that part only ran from the
debug hook and not on a system that uses ucsi_acpi. The runs with this
series were repeated with the code as posted; there the cable was plugged
in during suspend only once. The ones without it used an earlier version.

AI assistants (Claude and Gemini) helped with the analysis, patches and
descriptions.

[1] https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
[2] https://lore.kernel.org/all/cover.1798025833.git.tvlad744@gmail.com/

Vladyslav Tymoshchuk (2):
  usb: typec: ucsi: Free the canceled partner tasks on unregister
  usb: typec: ucsi: Do not run connector work during system suspend

 drivers/usb/typec/ucsi/ucsi.c | 30 +++++++++++-------------------
 1 file changed, 11 insertions(+), 19 deletions(-)

-- 
2.43.0

