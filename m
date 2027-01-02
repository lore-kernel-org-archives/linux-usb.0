Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899527;
	b=z1pBBcZU3z3NCfh5Yfm0a5VlK13sUjooLLTIirL9vz8BmXPTGkzAlrdD4tVjtGGg5mDt
	 8z3JaXDo8P8lHHwvgLt4ng27c6fpciXxa+xk4Osq5zXt6HTH7CHNDNAd6jtieFMNuD3yv
	 pc7q2g16wls9U6IZkQnnOTkU7gf+7q6ge2PvmzXxHiOXuKQDQR7+c+a5ePEP3UMF6JNc7
	 xPgOnyIWo1q0fmB5Sxw1JRuwkM/aPZjL3YTKiWPJeXmXx3HpqEZjvrqbE1TvsoDgQPBJP
	 kaPU9qr9Gv/wWnQu5TyCHqNyJdWTbluiOpjHi+2OTyYUUF1+5pRQsh+usJ3bYMEQADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFGRE4iJadftcY3pFVo8kyuMBVhn4nBdr8LBX5njxXU=;
	b=iLSGMzBf+D11zZ0ZxBj4//Gj+dOpoCe8vdlqljN/vqPMTEHhTqucENz86n7ZAmoIk+xp
	 6NbqPbyPtQkCQXv7Egpug3coEb5BJakngTyTicvsvaY0dyTYr5LtvHdIgUxYOjN7Bt/ZL
	 xGRWjMiIzOxjYyQU5IfSEOfZZ+JA5BPrpYkghio5BqSg5LFAVy3QLQDWJ8cXA3CAtXwf7
	 60DK9JcB7p9jRei5axS0ONYwhVUS5q6pyWZSvoBu9TjfY6MO02vGbNeb5vwNcQeEIf7Ob
	 tyVKjhp/PuWbBfYEUzqxk+OKSjhEhd+IRxM3LSU01bjZ9dgRuU7uO8nYUGdpWOkmbnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpiOq02G;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EBD606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 14:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpiOq02G
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so11043989eec.1
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 06:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899526; x=1799504326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFGRE4iJadftcY3pFVo8kyuMBVhn4nBdr8LBX5njxXU=;
        b=FpiOq02GBMZO7nOlvxHcF1WrDkkfxXq3Ab9Uqfky/aaSk+DZSSd2OQenwpk+wL/rwq
         QcCtKd8NoPJw1Up1L/M1bZOm7fp0XzwUFOfyRfKNzpQUQgdzEhRIC/kwlUuW+WeGktVY
         2gOJ0HzDM42ufIPsVK3NR7u+DhGRzJCor1EtWBxbd31PJGCqK8J4kxI2QUo0zg7Kajdo
         /alyhsqx9fV1NWegPtKISXIX5VPQTWTsKifQW0QrPhUSZv55cJmZfQfFxij37bE3eHDo
         6sZrZgT7xxpzlvbXZJLvJQDAao8qYWtdk9OlVOKMo6dte3AFCP7lIV24c2zh9fSiaTdJ
         4OPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899526; x=1799504326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFGRE4iJadftcY3pFVo8kyuMBVhn4nBdr8LBX5njxXU=;
        b=g0Jtl3aSX3HGnw4vgIgO+H87raL33UoggHQsuZ5vc4g7Qn16U+c5LlAblIoI1bPhRD
         sh2v2e4jkRFleC5d79tz1vs59gS4AW0vXAyU5vqgjwWT1MwoTB4cvq7z1V0oNo5YUofn
         LpUZDHibU+b9YTdhJwg4kDtFYqJxsAYCCysmGeo+PmVU+Eo6a5nDoCDgG1s9E63I8dnC
         MRf+8EwhQ02/ezUi/NGV7gN32kAb1lxdKJKh5U7TICetfvl1mL0vpvD5QgROo5mx4hsv
         aecs8AhEehCGNrhAZgKVQknUDKrLDm5wIpsZwa215RcEnJoLMV70nVAm6rZua6c238zb
         vu4g==
X-Forwarded-Encrypted: i=1; AL+hErF687mcbkcoHVkZ8TVwdLNFKNkdGykPu+MaW5s1nBkdB47SjNthOe2sLP48bwEUZq1M4O4qF2rawvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe3C3XLnUIdinZ5TiGQa0h0C2aTwbi69L3ke1kLIa96RW1QQrT
	RHz+6OAgg/Mb4UBSQx3J6VChp2F9TtAt9vMRaUmjO8L9v82edmnOAX+V
X-Gm-Gg: AZFdTZfon0YxxN/JENk1xprFTNL75AQjG2YKMA/vOjrOBOf/UhYKaA50kjtEl9jTxZx
	3vmeZIICyu6nSH5S6mkm7X7NqarF9QjfRpNx2X1b+bomP1Jm/flOnPaMGq5lu+MgpKHYI+QfDi4
	k4la/ibZGzWxsdJcxn+u5rYLl3WFq2l+u0Qqbghr/wvhVFrW2cWjn9VKZQYr51FU6wWpNqNDZDS
	JtB+/UsRognsWnu+f0yA6RfyD80qs5YCb5Gd+suvlTYJa0CVwIxU+McfLV54rmz97NrOPbBa9zh
	A9gjnCF70H3k8DLZ+dru16VD46F/Q5084YFTGm/4PhqCRK+L7h6WHPCLTARS9iK1j3ulfLcgxiA
	JXxT5f1epwXwCZ+QPEcp1+Jk856QnvBz109W9o4Z0/Pa2YGT5vbQMUdboUulLU3c3gCkM6FM0c8
	8JBOiiU8okvYvwuyXR3ALWtC5bRlym7GbWBiwBB2+aL764hKcuF1x/xkBXXxM7ABDbhdLc00kZh
	aPRA8VvL6YqGA8uNp24rTIPX8exPDPMSSHLudswUR+PZGamq2zGfKr5TaWX5JK5VF9wVxEk5I77
	D8ya7/bPCTBMEaxQMYO9S2NNEAbEA6L9F0m9iRXyYewvB6pQmWdUg1ymyGjqEujwvxH/VB5l8h+
	19kpY7vts0Qg3RodIU6aCHcPSYteT0Hfr3DnRLA==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr50086769eec.28.1798899526236;
        Sat, 02 Jan 2027 06:18:46 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:18:45 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 0/4] Silergy SY6862C power path switch and the FUSB302 sink path
Date: Sat,  2 Jan 2027 19:48:34 +0530
Message-ID: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

Hello,

The SY6862C sits between a USB Type-C connector, a 5 V supply and the input
of a battery charger. One of two paths conducts at a time, from the 5 V
supply out to VBUS or from VBUS in to the charger. The CC lines of the port
controller run through it as well.

I found no Linux driver for it. The registers are those of Silergy's
SYV682x, for which the ChromiumOS EC firmware has a driver [1], so this one
may fit those parts too. I can only test the SY6862C.

Patches 1 and 2 add it, with each path as a regulator. A port controller
already takes the 5 V one as vbus-supply. I found nothing in the tree that
switches a sink path through a regulator, so patches 3 and 4 add a
vbus-sink-supply to the FUSB302. Without them, a dual role port does not
charge any more once it has sourced, because turning the 5 V path off
leaves both paths open. That is why I send them together, although they are
for two trees.

The sink path has to be switched when two ports share a charger input. With
the path of an unused port left closed, its VBUS stayed up, held by the
other port.

This is RFC because I would like opinions on these:

- Is a regulator the right thing for the sink path?

- Does vbus-sink-supply belong to the port controller, next to vbus-supply,
  or to the connector?

- The node of the switch is the 5 V path and its vchg child is the other
  one. Would two child nodes be better?

- A board without a battery that runs from this path loses power if the
  regulator core turns it off as unused before a source was found, 30
  seconds after boot, or when TCPM turns it off in a port reset. I have not
  tried to solve that here, and I have no such board. Is there a good way?

Testing

The board is a PamirAI Lapis One (RK3576). It has two ports, each with one
of these switches and an FUSB302, both feeding one charger, and a battery.
With next-20261229 and a source on both ports:

- The sink path of each port stays closed from power-up until FUSB302 and
  TCPM have taken it over, and the board runs from it.
- With the FUSB302 of one port unbound, both paths of its switch are open.
  Bound again, the port gets its contract back and the path is closed.
- Unbinding and binding the switch leaves an open path open, and the other
  port feeds the board through all of it.
- The over-voltage limit from the devicetree is set.

An earlier version of the driver, on v7.4, also turned the 5 V output of an
empty port on and off ten times in a row, and VBUS followed each time.

Not tested: a board without a battery, the 5 V output with this version, a
contract above 5 V and enable-gpios. The driver does not use the interrupt
of the switch, so faults are not reported.

[1] https://chromium.googlesource.com/chromiumos/platform/ec/+/refs/heads/main/driver/ppc/syv682x.h

Utsav Balar (4):
  regulator: dt-bindings: Add Silergy SY6862C
  regulator: Add Silergy SY6862C power path switch driver
  dt-bindings: usb: fcs,fusb302: Add a supply for the sink path
  usb: typec: fusb302: Switch the sink path

 .../bindings/regulator/silergy,sy6862c.yaml   |  85 +++++
 .../devicetree/bindings/usb/fcs,fusb302.yaml  |   4 +
 MAINTAINERS                                   |   6 +
 drivers/regulator/Kconfig                     |  11 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/sy6862c-regulator.c         | 330 ++++++++++++++++++
 drivers/usb/typec/tcpm/fusb302.c              |  47 ++-
 7 files changed, 480 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
 create mode 100644 drivers/regulator/sy6862c-regulator.c


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

