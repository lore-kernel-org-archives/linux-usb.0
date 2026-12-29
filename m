Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514964;
	b=ubhFUuieoK9MQZ22sDOWDitvBfk23wRpJDXo8NUAML1N0udEXVt2ZSrNeIduCo2Km1PW
	 W+xldKENFIaCRu701D8qsrnYVszPrAWwZXG1x5S67eE1yC+jHvMKBM3gXvZLMMJ+CK2oR
	 yiZhDsFw0KaPVw2HXjZwG9vvDkrjlc/BIDCJ2JF+NP4C9cpCY2Or2E1D40jmTQJnJhcmu
	 di2YiTIVhwETMHzBoRTJypOBbEhhFhnJ99gWEnbc/6c/6i1zuN0A9Skjqa5ZOr2YSJl6m
	 ZAAZKr+zi6BPC3MtjDelZDI+zUgOHDSJEOaGRS+O2bFjRrlRsZ1XxINu0fYD6Mmngyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514964;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uhCT6bmYxrgqz9c8alXMfef7C2gvJAexBk/ZiYHzR+Q=;
	b=z/k2K5Dg98hUCqbhnS27GCYZbYoj4ybMF47sUMlwfKnp4sJTWPATJW1Jh9HYrN1nuVZK
	 mLb3EvAjnUbP3pLXAT7fkgzCbDLVlkNxg5mLsKS6Nhm4ph/z4MhyDtjE2km1nkg9Nza7b
	 k+YY4Hdrujiy6pIq2BrQ1f8LywIWAqWsPCkQg87OVCUiwLuSNcPA4UVn+aD01C9e+XSBc
	 vnC4j8MkLuCIbT8JdczaTFnbuo6701VuArzW7ujty6sX45afpuSsuhmeGoF507RIDLOfA
	 nbtBA+rSdUIL4OevTU89uWq4T/Al9cmgkePdUZbBiDUZrDoGENrDV/cq3Ig66RP5dYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VXZMsgdJ;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66CC8606A31F;
	Tue, 29 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VXZMsgdJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=uhCT6bmYxr
	gqz9c8alXMfef7C2gvJAexBk/ZiYHzR+Q=; b=VXZMsgdJ26sSFJm6PUzLidgM7l
	/mMs+N76T+rGKmbNkGwEhN+xy7mFdtHoZdWUyJimdYC+xDtRaYTvs7u03QoZ23ni
	xRYpXEfzim+mKdLR+qD1M+U6GtKJhoI/GG+5ze2ni6TtnQWrdBuFw5QCs3WWonMl
	ns31W7DKT1eaFaLDk=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_TEFKTNr7c2oAQ--.132S2;
	Tue, 29 Dec 2026 11:29:09 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	balbi@kernel.org,
	heikki.krogerus@linux.intel.com
Subject: [PATCH v19 0/3] usb: roles: support two connectors sharing one HS data bus
Date: Tue, 29 Dec 2026 11:29:05 +0800
Message-ID: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgCH_TEFKTNr7c2oAQ--.132S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ur18uw4rWryDCF17Kry8Zrb_yoW8AF1kpa
	yFyrZxJrWktrZxGw4xC3W8CryrGFWkGrsrKF9Fqw15Z3yfu3yDZFWktryUXrWUAry2kryj
	vFyUWrWxCFy7u3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sxn6iBKwAssz

On an SM8750 board, GPIO 29 selects which of two Type-C connectors
uses the DWC3 D+/D- pair. The mux driver gives each connector a role
switch but forwards only the selected connector's role to DWC3.

The NCM gadget enumerated at high speed on both ports. During three
port changes in device mode, kprobes showed no gadget reinitialization
or DWC3 soft reset. In host mode, the same flash drive enumerated at
SuperSpeed on port 0 and high speed on port 1.

Qianhui Xu (3):
  dt-bindings: usb: add USB HS connector mux
  usb: roles: look up role switches attached to a graph port
  usb: roles: add USB High Speed connector multiplexer driver

 .../devicetree/bindings/usb/usb-hs-mux.yaml        | 141 ++++++++
 MAINTAINERS                                        |   7 +
 drivers/usb/roles/Kconfig                          |   9 +
 drivers/usb/roles/Makefile                         |   1 +
 drivers/usb/roles/class.c                          |  37 ++
 drivers/usb/roles/usb-hs-mux.c                     | 371 +++++++++++++++++++++
 6 files changed, 566 insertions(+)

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9

---
Changes in v19:
- Replace usb-controller with a graph port. Use the connector port's
  reg as the mux state, as in video-mux, instead of an endpoint
  mux-state or a separate mux-states property (Rob Herring).
- Share one port schema and use usb-drd.yaml for usb-role-switch on
  the mux node (Rob Herring).
- Fall back to connection lookup if the port has no registered switch.
- Read the controller role at probe. Abort probe if the initial mux
  selection fails.
- Fix rollback, cleanup and fwnode leaks, reject disabled controllers
  and select MULTIPLEXER (Sashiko).
- Link: https://lore.kernel.org/linux-usb/20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn/

An AI coding assistant helped draft the patches and this cover letter.

--
2.53.0

