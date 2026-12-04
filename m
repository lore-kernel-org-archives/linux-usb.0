Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382017;
	b=hvfPdRMg2qveLvhB3VyJsdBw6n459R16d/xDBkXD/kBr8QZIiT5LHLtfIIb502l3UDdv
	 baHyPct/h2+VgVhYI008AoRgDKxSQeVHJGq4QaSoqz7yAAbSRJQBYqGLX1s6B4t8i08b7
	 dn/w0HcgM3efMFYoHtDJrX3m6N0MtAJXcXKJCSATYYLOaXkaOLqjXkyHsL5GJdnY9EuD6
	 L5UGG7BCJmhGs2arecFZJ3q9QGm+rtwuPV0SgLOOGadadrmbKGy2Fc+17jFuXkoxjfWNp
	 HOXUkuwy00WDLK8xK3GDiHgF1FZigvqzahyJ1gq7G6KMewDsKngiOePhxNrMnx9GrvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7C9sJgIzweVRUQSwzSFpjAERPm8KSGkHCDI8x636WeE=;
	b=1h7cADgtQd4HzYKg7Wo4jxi6UkRVYh1NwsQSEn6w2FAQi/AF14X/5Ug8AtOq0nvKjWMl
	 SAWZXTMaIIzu/DZRDDIof4gJm47bIB1xu7a9q70PaC6Hz/9yYrBwcx3CDmRKCtNr3UU09
	 wu6Ar9GqXg09aFRoazmsxNbXahlU9zzBx1uRJHx8L/H6pLFYUjyHTrXVzOlZtS3YaSoCC
	 2thmoA7863duJEa0mArpwiPw3LNCNjEz3oidnoGR3L/a9f5OlOeW5r6YR1jDD1R45vYdm
	 RySRvHJcW3+AjQkdkOxTvuxIKl/EIefgdISbSXlj/go9RPwQs8xMKXUj+Z5xtaSiXNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qrivoOTM;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF64606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 11:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qrivoOTM
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c513a854320so93738166b.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 03:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796382015; x=1796986815; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7C9sJgIzweVRUQSwzSFpjAERPm8KSGkHCDI8x636WeE=;
        b=qrivoOTMR91kUSU4OtifavhNOcyJQ4H1oXCjM2nuQULWmHV+VBGIACxjZKti74y/d0
         EtlBO8Ml5+DL6APbP/I1BBYKnijoaXVOhlkakY56ez1RFh3UFaiSPhk1zRty7PKLGQ1L
         pJHF44wWjmQKEQ9xC7ZaPXsNm1Hgc0kuD/tJX3iVn326rpclAwOvrBSUgm3JzsLBCJZ0
         hD+/MtvaRtiatynuJyQhofwWJQjtwHdTMGZ2xWbxrY6xRk/SmxWRCZn6DBjmRzjW4ghM
         uDnR0aIMVKxFnQfwovp7vZ61hIthuKUllS/zVMUEe1QM2KbCusW6Db+rJkE5jSOV7L0K
         CECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382015; x=1796986815;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7C9sJgIzweVRUQSwzSFpjAERPm8KSGkHCDI8x636WeE=;
        b=rVTFefQUdpAtfFyCBiwVr8U2a1oGkHgI8PbYiHI6U3qUw0zIiZ6qCwcQa2U3SScJW0
         Kj0+6tTTUIXWhAe5VTlw3dcKP9gXKUJAq/XLkyOfXXGCXXMezShzG6J1+hhmXZOGKlLD
         BlS+MxZJygT4V5mNBuYMKnXmGRHJD8ABTi1duSqgXylT801FSBDHOJhXQdZ0UEHQDNZm
         zd8z90HJorzz+e1TMFBJS2BEuEQoyXxUbyLrlGFlIqpcYZURHPx9zo10eiExyMZa2hvl
         jzhzZhE466JcRduJ1l+QDaH67nW+MMJKXaSIYXVfNHZMipu4NAeYed/0d3BykLK2MbTL
         HLJw==
X-Forwarded-Encrypted: i=1; AL+hErEky/kfBHwdTk3jDmTh3IkkX+JTDcWyU9tFo/uZNB+zIjpXzMnHORMW9SIu3/Mp9JNNlJ5dRgRM9ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z8USWYwryVXR31X3jPzz4BlNIbi67uWpQtb2BlQmKQpSN6DM+oW
	vH9m7flGh80JaiROq4yFbpCG6Vpk4Choyvuwyh7JOA4MH+TPFXBBAchePRwtcAXj4kg=
X-Gm-Gg: AZFdTZeSRJhK1Agg9uF1DO37Zf1BzpEHZ8ZY3lRC4G7J03z5mh0VA6+NIbgmYRQrtLV
	toLLf8PviKeEQAd2heOIrf3o/BM8RzcHy2BLFmx0DpvLhEv9k61NIx7auDNwFVu6+k3GkT4s2fq
	o9L9hoRiguSFKgbQbaY/gLfUka7Q7tGK6rxxFq1IRl3FjU9cEx9HtUFg4RWXoLeCO7YGqqMOszD
	zGbtRuehxRhcoMWbfR3fjqWAs454jnKRdfRUhid9ncqDaJDudbjvOYvcPAJ5dxhqJnE25oDn7hs
	heY3jMERZQt36YHajwZStEJO+Wbq+KHTXK2o7ATItAFxoaRyZpQkvBevJRLdqiNQb+1hBax40pW
	tLkRJq2JUflMfPcsDNmV7Y3QFJonGkxPDZ5RJ3ScanJXWbpQ25cjk7z6M8mOgKXEYQfGbJihp+r
	cwj/1C1LfjwjEmHStGN8vlSn8aESY/nBrLGaUZPfF9NLIkjCbkJkALDsZ0HnTQvLX7sS/BgJtNn
	zc0RmBCueovfAg2TjeSkoKAhlQjCsdd1eRBO69RH+ZL+pL7IbQciT0wnSzA6DsMyz/TVWrlgJOa
	Ue/k5cTNVc4kPKimWu+LEZKZp+/ut0gPlGIM+DlUnxoiE3RJ6Ox6wUBHKJoRfxI5YP/QjPg8GRn
	KKSTJ7ibz0ZoHmNNgNA==
X-Received: by 2002:a17:907:1b1b:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c52621ffa60mr126016766b.21.1796382014729;
        Fri, 04 Dec 2026 03:00:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm100725666b.47.2026.12.04.03.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:00:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 11:00:13 +0000
Subject: [PATCH v2] usb: typec: tcpm/tcpci_maxim: report BC1.2 current
 limit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-tcpci-maxim-bc12-v2-1-3c8ccacc9bdd@linaro.org>
X-B4-Tracking: v=1; b=H4sIADydEmsC/32NQQ6CMBBFr0Jm7ZjORGp05T0Mi1KnMIlQ0hKCI
 dzdygFcvpf89zfIklQy3KsNkiyaNY4F+FSB793YCeqrMLBhS8Q1zn7yioNbdcDWE+Pl5kwI7ZV
 ebKHMpiRB1yP5bAr3mueYPsfDQj/7J7YQGrS1FUNsSEL7eOvoUjzH1EGz7/sX716tl7EAAAA=
X-Change-ID: 20261125-tcpci-maxim-bc12-49a0ffb71d26
To: Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Maxim TCPCI (MAX33359/MAX77759) ports attached to a non-PD source
advertising Rp-default always report a 500 mA current limit, even when
connected to a CDP or DCP source that can supply 1500 mA, and still
report 500 mA when no charging source is detected.

Commit 9d44cf247e7d ("usb: typec: tcpci_maxim: implement
get_current_limit") returns a hardcoded 500 mA workaround instead of
reading the hardware BC1.2 charger detection result in CHGTYP[1:0] of
vendor register BC_STATUS1 (0x87). On MAX77759, BC1.2 detection is
enabled by reset default (ChgDetEn in BC_CTRL1 0x8f resets to 1); on
Pixel 6 attached to a CDP host, BC_CTRL1 reads 0x81 and BC_STATUS1
reads 0x02 (CDP).

Replace the hardcoded 500 mA return in max_tcpci_get_current_limit()
with a read of TCPC_VENDOR_BC_STATUS1, returning 500 mA for SDP,
1500 mA for CDP and DCP, and 0 otherwise or on read error (matching the
tcpci_data::get_current_limit kerneldoc). Note that compared to the
hardcoded workaround, boards where firmware explicitly disables BC1.2
detection (or where detection has not completed yet) now receive 0 mA
instead of 500 mA.

Drop the broad workaround comment above max_tcpci_get_current_limit():
BC1.2 detection comes from the TCPC itself (as documented for
tcpc_dev::get_current_limit), not the USB stack, so only the SDP case
depends on USB enumeration. Keep a focused comment on CHGTYP_SDP and
return 500 mA (matching fusb302) because TCPM queries
get_current_limit() on entering SNK_DISCOVERY and SNK_READY and has no
conduit from the USB stack to report enumerated limits later.

Tested on Pixel 6 (MAX77759) with SDP (BC_STATUS1=0x01, 500 mA), CDP
(0x02, 1500 mA), and DCP (0x3b, 1500 mA) attach and hot-plug.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Rebased onto gregkh-usb/usb-testing (d6ed2c3c5bb6) as a single patch
now that tcpci_data::get_current_limit and the initial tcpci_maxim
500 mA stub have landed there.
---
Changes in v2:
- Rebased onto gregkh-usb/usb-testing (d6ed2c3c5bb6).
- Dropped v1 patch 1/2 ("usb: typec: tcpci: add get_current_limit
  callback"), superseded by commit 29bef51f3cf0 ("usb: typec: tcpci:
  implement get_current_limit").
- Updated v1 patch 2/2 (now the sole patch) to replace the hardcoded
  500 mA workaround added by commit 9d44cf247e7d ("usb: typec:
  tcpci_maxim: implement get_current_limit") in place, keeping the
  0 mA return on CHGTYP_NOT_ATTACHED or read error, and updated the
  commit message accordingly.
- Dropped Heikki's Acked-by from v1 due to the changed baseline and
  commit message.
- Link to v1: https://lore.kernel.org/r/20261125-tcpci-maxim-bc12-v1-0-656e01201efb@linaro.org
---
 drivers/usb/typec/tcpm/tcpci_maxim.h      |  8 +++++++
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 36 +++++++++++++++++++++----------
 2 files changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim.h b/drivers/usb/typec/tcpm/tcpci_maxim.h
index b314606eb0f6..8290201f8ae3 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim.h
+++ b/drivers/usb/typec/tcpm/tcpci_maxim.h
@@ -10,6 +10,14 @@
 #define VENDOR_CC_STATUS2                       0x85
 #define CC1_VUFP_RD0P5                          BIT(1)
 #define CC2_VUFP_RD0P5                          BIT(5)
+
+#define TCPC_VENDOR_BC_STATUS1                  0x87
+#define CHGTYP                                  GENMASK(1, 0)
+#define CHGTYP_NOT_ATTACHED                     0
+#define CHGTYP_SDP                              1
+#define CHGTYP_CDP                              2
+#define CHGTYP_DCP                              3
+
 #define TCPC_VENDOR_FLADC_STATUS                0x89
 
 #define TCPC_VENDOR_CC_CTRL1                    0x8c
diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index d6a4fce3c80d..6d966a6fc3cf 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -5,6 +5,7 @@
  * MAXIM TCPCI based TCPC driver
  */
 
+#include <linux/bitfield.h>
 #include <linux/interrupt.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
@@ -485,18 +486,31 @@ static bool max_tcpci_attempt_vconn_swap_discovery(struct tcpci *tcpci, struct t
 	return true;
 }
 
-/*
- * This callback is used by the TCPM to determine the current limit to set when
- * Rp-def is advertised on the CC pins. The actual current limit comes from
- * other subsystems such as the USB gadget/host stack (USB 2.0/USB 3.2) and
- * BC1.2. As a workaround, report the USB 2.0 current limit of 500 mA to enable
- * charging when the device is connected to a non-PD source advertising Rp-def.
- * This can be removed once a mechanism for the USB core to communicate the
- * current limit to this driver is implemented.
- */
-static int max_tcpci_get_current_limit(struct tcpci *tcpci, struct tcpci_data *tdata)
+static int max_tcpci_get_current_limit(struct tcpci *tcpci,
+				       struct tcpci_data *tdata)
 {
-	return 500;
+	struct max_tcpci_chip *chip = tdata_to_max_tcpci(tdata);
+	u8 status;
+	int ret;
+
+	/* Returns 0 if BC1.2 detection is disabled or has not finished yet. */
+	ret = max_tcpci_read8(chip, TCPC_VENDOR_BC_STATUS1, &status);
+	if (ret < 0)
+		return 0;
+
+	switch (FIELD_GET(CHGTYP, status)) {
+	case CHGTYP_SDP:
+		/*
+		 * Assume a configured USB 2.0 device until the USB stack can
+		 * report enumerated SDP limits to TCPM.
+		 */
+		return 500;
+	case CHGTYP_CDP:
+	case CHGTYP_DCP:
+		return 1500;
+	default:
+		return 0;
+	}
 }
 
 static void max_tcpci_unregister_tcpci_port(void *tcpci)

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261125-tcpci-maxim-bc12-49a0ffb71d26

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

