Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336871;
	b=nz4Q3KPHiTDdw9cJRkRHB879IpKeMESuJbKMO8gRG52PHpMEXzk0IxQgY9ie+AEx/DbK
	 DtcGA+UqUTeMx2QfPwfajNvQjeKTe/08VjuXV3GsY6v1rJeeKSsO77Effz7eQ/gCssuGk
	 r5uPDQ33jghhcghOxmwTFqvInUbvfxv4773iojeENNbwTOLIxZZ5TnymJ3H3wBJYiOp1k
	 2GNEyq0Tj7lUxj8BjPM4AOMbrCs98Qh4kdAL/PFuQZOaXWCELAzkUU8wAJl0WqqfDhyqF
	 snek/+EKlgehre2ziYT+ubsaCtjB9RayEjRvT0+AR6JBFNP/Bt6E7Z188gNffEi2Crw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/VDRTa7zEWYAS1OiyihMjOC6XKH91eK1NGGY1Ys/bTM=;
	b=1sUo/KFu5uZtApFhX1o7uxWfxNPScF2b6NiZgQS1KQ1lGblROUcOm4TEo7/YAaKNmAE/
	 8x2ASbkLLqvyZw51aN+VrG4hkmFhDgrwnC02C2OoKzoONwJG/OWj2076vrDZW2O5PzDmq
	 nL5EEszz7VYxiR+eI2RXae4H4mOcDnc0yl/AwN2GSlUtxw9q2y5p9BxZbixI/xA8aVsGR
	 pGzJw7QKH0xcJQSiBO3Cs89SzDOD+NXns/o0buVVLqa0wIYeeCV35kOcSauM+CkaD25DF
	 wq2Pe6agokSpITuddUoGoss3XFHS3ws1GJkevjxJVL9I1kPoLk8i1Etzp0GmOoVg/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=A4jZbVx0;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13EAE606A320;
	Sun, 27 Dec 2026 02:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EAE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=A4jZbVx0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=/VDRTa7zEW
	YAS1OiyihMjOC6XKH91eK1NGGY1Ys/bTM=; b=A4jZbVx0+YUtvyPFt4xrL/SZF1
	6lw7pPOcxb/SuObzVxCMrviSBYSxsvYUYa3VswnoQDXclHohtqFDj3LYwLHgyqej
	qk+/0KvY4WSZNSY1WnwqKshsmvk47AHBer+WAi4KUhtJVIIMpN1Tr0pZuaTiHxFT
	NYFb7MGyey4B/hbh0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXCC1ScTBreXWgAQ--.966S2;
	Sun, 27 Dec 2026 10:00:51 +0800 (CST)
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
Subject: [PATCH v18 0/3] usb: roles: support two connectors sharing one HS data bus
Date: Sun, 27 Dec 2026 10:00:47 +0800
Message-ID: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCXCC1ScTBreXWgAQ--.966S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KrW5CFW3Gr1xWFWfAFW7CFg_yoW8urW8pr
	Z8tFsxAr4kX34fXwsrC3W8KFyrGa1kJr9rJFW2q34Uu34rAa1UZrW8tFW5WF9rCrn3Wr1Y
	va47W3yvka47CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU90b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjc
	xK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG
	64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r
	1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x07betCcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARENB2su-KcOKQBVs2

Two USB Type-C receptacles can share one High Speed D+/D- pair when a
multiplexer selects which connector drives the controller.  This series
describes that mux in its own DT node and binding, adds role-switch lookup
on graph endpoints, and adds a separate driver that owns the mux and both
connector role switches.  dwc3 is unchanged against usb-testing.

Changes since v17:
- the mux and both connector role switches are no longer in dwc3; they
  live in drivers/usb/roles/usb-hs-mux.c and their own usb-hs-mux node
  (1/3, 3/3)
- switching connectors with the same role only flips the mux and does not
  reinitialise the controller
- rebased on usb-testing (ed33571be2468)

Testing: both connectors were exercised in device role on hardware; a
same-role connector switch only moved the mux and did not reinitialise the
controller.  In host role, a device enumerated through xHCI on each
connector (SuperSpeed on one, high-speed on the other).

Qianhui Xu (3):
  dt-bindings: usb: add USB HS connector mux binding
  usb: roles: look up role switches attached to a graph endpoint
  usb: roles: add USB High Speed connector multiplexer driver

 .../devicetree/bindings/usb/usb-hs-mux.yaml        | 120 ++++++++
 MAINTAINERS                                        |   7 +
 drivers/usb/roles/Kconfig                          |   9 +
 drivers/usb/roles/Makefile                         |   1 +
 drivers/usb/roles/class.c                          |  45 +++
 drivers/usb/roles/usb-hs-mux.c                     | 327 +++++++++++++++++++++
 6 files changed, 509 insertions(+)

base-commit: ed33571be246833f63e637e6333cceede7be2ab3

---
Prepared with AI assistance (LLM coding assistant); reviewed and edited by
the author, who takes responsibility for the content.

Changes in v18:
- moved the receptacle mux and both connector role switches out of dwc3
  into drivers/usb/roles/usb-hs-mux.c and a standalone binding
- dwc3 core, core.h, drd.c and debugfs.c are unchanged against usb-testing
- fixed same-role connector switching to only move the mux
- added hardware testing of both connectors
- Link: https://lore.kernel.org/linux-usb/20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn/

--
2.53.0

