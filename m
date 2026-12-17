Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495752;
	b=C+79pbKD4319ZuTIEKRIcn5gBYvBs7o1JgmRhKKm8vMugMYdElg6Vh1tT60fc+oAmHrF
	 ngPk6oWYLq3MKrHxrvdnIukf/FUSAsJLdb4pmsUX3wZTKPQbNQl2NkEXpYWGcpPSKfFD7
	 E+d7MQb9ES6+2PesdedlZ9TUv73bs9D1vK3aDCxRWBTBPLL8/KqwpomXf3UPN2QrUuUaV
	 EuBam8dWPakRyVDnW3DRaQwSTGjSTk0z9D9I7PsiypznkhmbyhVEJGcCji5q+AagZj0ab
	 EQB8Z/usj2DaySZNEBoWjAguvjsCvbiOO7haBOlTa1i9j3RhXOdoRz4TtYQaLkckQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
	b=VTg3hCzGPBSl9s379Bggj3cfegSGrQLbprTl6jmzihDpMnB6i2QQxEH7GNjBisWQwswY
	 7oTpcW7xU8cNxTZ7CdjWWWF5xA0DvjNpcRt5JvjQu0Z4iqg41Y8qIFLK637exT7MWrkL0
	 Vtft/t/0+ENnEk+fYTz2vPri6or0VyBcG2dQfqTMThBNgyuvLMNu1jAQtAYxcYu4YsHsl
	 9PEw6ySE6h+I3JG5LYdmyYthWuHll9DUYa0gK8QrK/jLU0pjAno7uEvYBJCnddR3TVQPX
	 FngeIp7YuZkNaXoXV2S/WC9+Jols1e4iIjjLbz7zBAfYt+nybXE6Nlzv9PJIrwTJRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyTVs+IM;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78165606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78165606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyTVs+IM
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8ef7387257fso25972b3a.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495752; x=1798100552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
        b=wyTVs+IMrKmmBxlSyjziRkaiEiRyXpOERmRGSVkpli49cLz6TNhtvKHVxYr4CgQ6qw
         LAQ2QfQLgkJi2iOuWdoB3zcAEu0TcvOsnUzMVHgy+a0DarUrSBH6wJH+45PAeOSmkREc
         1SCC8Afr7WbFSVqzc/fi1gsHMa8SctX9bD4vA9zD3fqlFAEFGHEo4JNDd8PFbqRZMoWO
         1moMGqo/hnUViBReUcjZ+7JlM0UHqprdDZSL9uN7F/VEicIwbHe8Aj4tdCSOdiG0nlNB
         0ZE5/Tx4nvYIvclxnJvFwYvEDSzW570Vdn5kgTp5HOYk3vBEtaMzNlpDhLnENgLziZIX
         in7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495752; x=1798100552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
        b=yfs5Ph3gMtq3tr/3EHe/9TfUuScXz5/LETVEPMX3cr2EmpfyiGGqXyQ6hS7XSZxwI9
         UoqulBgOTYge3iTM/nTxg3rHuuot5GLHZ+YR0/tbHfHWF3Y82N0TO6hwD571OsGU1RVb
         oHQDFaeAuga+mJOHvTu1iLdIRh7hPoB6IWt9reO3YZjd3UT0HavB4znk+Co9qlnr59eR
         +S98+EFyZ/8mWuG36/Lsq3IOgPzglDqxQ10WkcuWqzwIjLuknavczf74hi6Zz+o0GRyv
         9eRm/YItK93FhCiusOA+WVqS3T6Jj+kBGTFFkB8+3v5ylmBgBdxlwqAlSmD1VvQzn1eN
         nhbQ==
X-Gm-Message-State: AB4q+uHky86GHJbHhzdf1XSugaNJTi7pGEF5/GPOpdRAfhaoh+QP9VmA
	4Pkq1ANn/PY0sZ8hdwrPltRWP2WV5ecp78MKsoIp8L9Tk6/l6COFc/OA7RiSO7x1cqM=
X-Gm-Gg: AZFdTZePYEKr2jCKNR+6DgD+oUfbu0GGq6BnRi7BFWGP0DnuojUFbXN9v+HtfDBevN1
	hwR7RSyTTyhAx9iAewpBRXE0FaZKS++gONrtjneHsFxI5nV/fdVDz+Bc/VFH14cypgtJhTnq8Nq
	RWrjFbgD2ZbihP73hDCD369F5nBL9je258oFl57G3nHe0ahpjaj+io9/dhsm0xLVpYrjXltKnYi
	vmXrA7efjp+1kYO18j9S3nDbsS9xnhwcqqJ3XSxaUvM1QxsNin+SdcD8LwGxaWRA8IeiFTkomIN
	vSVuXig7ajZTcq35XdVGtRFW7Jot3Bb82mUrREyl1TxQzvQR5OTvGceo0Fqs/bqRcQLuaqZulNN
	jyN1ic7caoOkBD+W5LuoQfvGA9dcpgfAxQHNaA2FqIWgah9vUSlkl3FVVf3JISqc7KraVedLOgZ
	Dkq10Vt1Q4YoSEU2ef3CWbxxbpE/3LG1NlcCw0UZrB4UFnc2Z3LVjldpuHTTgYPsbl2xjZXBhRw
	CInGDbnD/6hZTPA9aluxpnihF1Zuopxvn5ad3pOFcueXNFhWrfheFXCnRySE9ZKqU7YV7n3xbLD
	zIgXDyINOeDioUcGZ42ljk9H3Hi2D92vFwqvG9VK2fhNKShg28PMNA==
X-Received: by 2002:a05:6a00:c2c2:10b0:8f1:a677:decf with SMTP id d2e1a72fcca58-8f20bd0c28dmr1110751b3a.0.1797495751782;
        Thu, 17 Dec 2026 00:22:31 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:31 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Alexander Sowarka <alexander.sowarka@linaro.org>,
	Alexey Charkov <alchark@flipper.net>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] usb: support the Xiaomi Elish onboard keyboard MCU
Date: Thu, 17 Dec 2026 16:21:55 +0800
Message-ID: <20261217082218.451648-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through an onboard
Nanosic WN8031F MCU. This series describes the USB device and its
supplies and registers it with onboard_usb_dev. The board DTS will
be posted independently. The functional HID driver is a separate
submission and matches the enumerated device by USB ID.

The duplicate pinctrl ownership reported for the v1 board DTS will
be handled before the board enables the MCU node with pinctrl.

v1: https://lore.kernel.org/r/20261210025628.3190701-1-liujianfeng1994@gmail.com

OpenAI Codex helped revise the binding, USB match and changelog in
response to the v1 review.

Changes in v2:
- Identify the Nanosic WN8031F MCU.
- Use common pinctrl properties, order interrupts after reg, and simplify
  the example.
- Name the USB vendor constant for Nanosic, per Fei Shao.
- Split the board DTS and the functional HID driver from the USB series.

Jianfeng Liu (2):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
 drivers/usb/misc/onboard_usb_dev.c            |  2 +
 drivers/usb/misc/onboard_usb_dev.h            |  6 ++
 3 files changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
branch: elish-keyboard-usb-v2-20261216

-- 
2.47.3

