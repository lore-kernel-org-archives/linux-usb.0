Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464751;
	b=bcvn84NkRlcODFJ4VaS39u4zmQ/olE2PbQmv06VxlU4dlmLrL8gY8Hyjg7hkGvBWqL1G
	 qPI60HOGBS7St1nTDk6/cFqEQDQLnuOXpqvLjUqM4aNLaSrmIXjdE+eK/uKfW6F6ZRnhh
	 sO2pmg3atQP9kqOry2coKySIn0bowpSJ9/sa75q3FhUj/OQ2HC8C5u6FpcBPKOVN3rVjH
	 ZRWHHGXNiVEPZie8+yYf5ZelhPz9suwacUeCtQZcznQIJBD2tewTn6eo0++7d1UvjlTlj
	 SqJCgMcjlglbMsgoaLUNutVAP16ku24+eD50T+8oOrSJicQPDr169jZ61xRE34MddJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464751;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fW7QiQ+9hQEfXfEwXjshGIxXxQl0w9wLZpZvftEYfoo=;
	b=AB9C1DmG8wQFsAAsdeHpbyp2R+wc3xhVS8DD2D+ldA4Qpv8HRr+q1CvSmJb+DTK/QuT+
	 6P8jZXCYrFW1oUx/ASMJIVuvJ4YKLNz5eih22hU4nz0CL+bL7/arsxqD6wGtzYFR9OGln
	 CFb1ipNJ44aVzIXHpX7AlPCx6x/kKLGJAzvizMXuETAoLAyfjERSTg3U9kfNNm4eWRj/Z
	 aRlFGt78cTKnCg2YBfLMluZW+k7+kFcwbUULPop1ItnTa/tHEVUhOzfTktl6RNCY/SCc2
	 6GNuVAPsKbXDLeDGjbujIqnUQwtvO0ECSv9RsSyT1XdIyeJQjXKEQJdDIsVKKYg2DmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ztmt.nl;
	spf=pass smtp.mailfrom=ztmt.nl;
	dkim=pass header.d=ztmt.nl header.i=@ztmt.nl header.a=rsa-sha256 header.s=protonmail header.b=cDUEumGH;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46865606A683
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46865606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ztmt.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ztmt.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ztmt.nl header.i=@ztmt.nl header.a=rsa-sha256 header.s=protonmail header.b=cDUEumGH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ztmt.nl;
	s=protonmail; t=1798464749; x=1798723949;
	bh=fW7QiQ+9hQEfXfEwXjshGIxXxQl0w9wLZpZvftEYfoo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cDUEumGHadHBVv/P4O7GvumoDDG831jB8NR5eglxON0rN6T6Nm4RXyAlfSUhjzUNf
	 aA7Las8eTdBJF4Iy62ucvObuIjy1Sltk44Kxm7EeKcemG8IG7a0Rn7g+2dQe9WaWll
	 HkUsC0XQGoAf/OlY33qp7Pufpoh+FK/9mTs+BKC9bmwhASXl+Nniu5EfnZBjqPNhZt
	 Hx6xfRk6XLjufWaAauzzpd50MeIb84zxYDEIGrNDPYTwp7ue5vSzuCzNvUt8cvwKI6
	 VU4NRneFq2WcwONqV0T7U8BAxAh6HF3DQujwT/CI1fRv3s78uR0zQMQWvcBw6EmHur
	 5AdMSizbGLMPg==
Date: Mon, 28 Dec 2026 13:32:23 +0000
To: Sakari Ailus <sakari.ailus@linux.intel.com>
From: Hielke Kramer <h.kramer@ztmt.nl>
Cc: Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, Lixu Zhang <lixu.zhang@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Johan Hovold <johan@kernel.org>, Brian Helba <brian.helba@kitware.com>, linux-media@vger.kernel.org, linux-usb@vger.kernel.org
Subject: [PATCH 2/2] media: ivsc: ace: Probe sensors again after switching the camera to host
Message-ID: <20261228133212.262489-3-h.kramer@ztmt.nl>
In-Reply-To: <20261228133212.262489-1-h.kramer@ztmt.nl>
References: <20261228133212.262489-1-h.kramer@ztmt.nl>
Feedback-ID: 96451309:user:proton
X-Pm-Message-ID: 5f7e5f39a91ccb3096d6437cd215b98a39d99250
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The camera sensors behind the IVSC depend on it in ACPI (_DEP), so they
are only enumerated after mei_ace has switched the camera to the host
and called acpi_dev_clear_dependencies().

When the IVSC and the sensor are removed and created again, for example
because the LJCA USB bridge they sit behind was reset while resuming
from hibernation, that dependency has been met already and nothing holds
the sensor back. Its driver then probes while the IVSC still owns the
camera, and fails:

  ov01a10 i2c-OVTI01A0:00: Error reading reg 0x300a: -5
  ov01a10 i2c-OVTI01A0:00: probe with driver ov01a10 failed with error -5

Probe the I2C devices that depend on the IVSC again once the camera has
been switched to the host. Met dependencies are removed from the list of
ACPI dependencies, so check _DEP of the I2C devices instead.

Fixes: 78876f71b3e9 ("media: pci: intel: ivsc: Add ACE submodule")
Reported-by: Brian Helba <brian.helba@kitware.com>
Closes: https://lore.kernel.org/linux-usb/CAPwbRufPfXvUzy9qzrf52Jj2gnA3X_MW=
esDGu0nnh9CZexFQng@mail.gmail.com/
Signed-off-by: Hielke Kramer <h.kramer@ztmt.nl>
---
 drivers/media/pci/intel/ivsc/mei_ace.c | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/media/pci/intel/ivsc/mei_ace.c b/drivers/media/pci/int=
el/ivsc/mei_ace.c
index 45baa593f..15bba0f74 100644
--- a/drivers/media/pci/intel/ivsc/mei_ace.c
+++ b/drivers/media/pci/intel/ivsc/mei_ace.c
@@ -21,6 +21,7 @@
 #include <linux/acpi.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
+#include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/mei_cl_bus.h>
 #include <linux/module.h>
@@ -432,6 +433,35 @@ static int mei_ace_setup_dev_link(struct mei_ace *ace)
 =09return ret;
 }
=20
+static int mei_ace_reprobe_consumer(struct device *dev, void *data)
+{
+=09struct acpi_device *ivsc =3D data;
+=09struct acpi_device *adev =3D ACPI_COMPANION(dev);
+
+=09if (adev && acpi_device_dep(adev->handle, ivsc->handle) &&
+=09    device_attach(dev) <=3D 0)
+=09=09dev_dbg(dev, "no driver bound after probing again\n");
+
+=09return 0;
+}
+
+/*
+ * The camera sensors depend on the IVSC in ACPI, so normally they are onl=
y
+ * enumerated once acpi_dev_clear_dependencies() is called below. But when=
 the
+ * IVSC and the sensor are created again while their dependencies are alre=
ady
+ * met, e.g. because the LJCA USB adapter they sit behind was reset while
+ * resuming from hibernation, the sensor driver may probe while the IVSC s=
till
+ * owns the camera, and fail. Probe such sensors again now that the host o=
wns
+ * the camera. The ACPI dependency list can't be used for this, as met
+ * dependencies are removed from it, so check _DEP of the I2C devices inst=
ead.
+ */
+static void mei_ace_reprobe_consumers(struct acpi_device *adev)
+{
+=09if (IS_REACHABLE(CONFIG_I2C))
+=09=09bus_for_each_dev(&i2c_bus_type, NULL, adev,
+=09=09=09=09 mei_ace_reprobe_consumer);
+}
+
 /* switch camera to host before probe sensor device */
 static void mei_ace_post_probe_work(struct work_struct *work)
 {
@@ -454,6 +484,7 @@ static void mei_ace_post_probe_work(struct work_struct =
*work)
 =09=09return;
=20
 =09acpi_dev_clear_dependencies(adev);
+=09mei_ace_reprobe_consumers(adev);
 }
=20
 static int mei_ace_probe(struct mei_cl_device *cldev,
--=20
2.53.0


