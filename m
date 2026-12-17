Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504001;
	b=3OEQxIyoQ+8JmFYAG1nSZNaW//HMmvSiROLFhscZ6u5FPNoahsK2Devk5ZNKNgR7FEeL
	 9NP4NVgfBx4+QtqCnHQDBJ+TfX49XjPyKs7ZoeZ3JIqMPD21Tb8kQ05FKjryUB9IPlYXX
	 VCjhb19g+8Va7tpW1+rmWimerL0FJdBpYm3hzlPmD+5sywpjzbw12gdG/L6iocyY7h5bz
	 44cp8VJw/Pg8ZIhD9xhPWeQZxecM/uVWQOU/mfQs9T/GndLAb66q9sM6Hsq466ke7uC39
	 6Nt2x8w+kC26NuQAIg8hbfc9s+Csom2XF4ZtJHDhuiVsPxduip4d5qLf/fWicm7pwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504001;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uAv7aysQKEMopgn9uVVmPlmWO02cIMeYHbF7oNVpTvA=;
	b=pAO9wq9x7ITmpleHSf3s17io+77SMRX62lSpMcJ8lSq7E07G5AQgu5VnUhS480YhNtxN
	 olKIe/Ue0oc1OAMmjwDNB8AGboQGqVug5AEfr5z+0/sxNLzThFsKNVPcKoSKwH5Y0M/q7
	 dissAl4ghD/1HeLUwFgPzQwTnTvt/E4MwJzu3ek9zNxoBVW/w5u3j8uU90tj8LSeNG+Nn
	 nwIWPz4YoXkzDqtE28Rhupws2JEH5JbmZQJWq9LLEiT1gmeCuCVrqTnsahwq9NASX7Qx8
	 Pu4V3ENfnhOsmXKTb+RcrE0uc0YdBKwk+RBosqS21nOLgNPt3dS7NGWPktD6RmsUn3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rojx6j8Q;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A195C606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A195C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rojx6j8Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797504001; x=1829040001;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/sefR6yGHJ4JFp/bgGbMHZYvM2qvx6/zOa5Fdu9DGCU=;
  b=Rojx6j8QMZgqZgH9nw34WwDqaZrPH6CLUTZBbpLEXSYRhdu0H721nuTj
   NcYle9IiQLKdh1l30Uo97nChJ2sPzTI9zwGz2ObxptOaVMpKiN87oliCj
   DS58sHY9ars2Jw0vlNmaXzKuoxEmjAA9tKOrfJavkouYB8fegF5YnB87H
   y7JEiaBqld8ljLTEaE/nUdbRpzgseqTu8sIA6lEMn2mVNmQ7rhbkkYy/p
   8xKrlkB3OfIZyWXE6n2afezSmDE6emengs1xUWyUT7IMXNlzJ6FWL3BPs
   ukqdGljgHx79TU5TmQNQYq8B29v8KaKMWcLBS9V/vN0BB7fcD6yS3Jjic
   Q==;
X-CSE-ConnectionGUID: hEMSdU9hTu+SEYhe7FKbGg==
X-CSE-MsgGUID: dOYKbqVJRmyP4h73yQESew==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1381999"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1381999"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:40:00 -0800
X-CSE-ConnectionGUID: t0Jb+nr5Rj6zx6tB0ago1A==
X-CSE-MsgGUID: MxZ6QUxgQIaxkjo+YPpXtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17688931"
Received: from nneronin-mobl1.ger.corp.intel.com (HELO [10.94.253.142]) ([10.94.253.142])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:39:58 -0800
Message-ID: <cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
Date: Thu, 17 Dec 2026 12:39:46 +0200
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Philipp Plocke <philipp.plocke@delta4.net>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>, Augusto Caringi
 <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
 <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
 <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
 <45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
 <b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
 <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
 <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
 <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
 <eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
Content-Language: en-US
From: "Neronin, Niklas" <niklas.neronin@linux.intel.com>
In-Reply-To: <eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 17/12/2026 11.30, Philipp Plocke wrote:
> Together with the earlier result (write skipped, clean poweroff),
> setting OS owned on these controllers is what triggers the warm
> reboot on this machine.
> 
Hi,

Could you test one more thing? This checks whether firmware reacts to
OS Owned already at boot, or only looks at it when entering S5.

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index e278db940a58..ef22efd45ad3 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -947,6 +947,34 @@ static int xhci_pci_poweroff_late(struct usb_hcd *hcd, bool do_wakeup)
        return 0;
 }
 
+static void xhci_pci_release_os_owned(struct pci_dev *pdev, void __iomem *base)
+{
+       void __iomem *legsup;
+       u32 offset, ctlsts;
+
+       offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+       if (!offset)
+               return;
+
+       legsup = base + offset;
+
+       dev_info(&pdev->dev, "Before: USBLEGSUP %08x USBLEGCTLSTS %08x\n",
+               readl(legsup), readl(legsup + XHCI_LEGACY_CONTROL_OFFSET));
+
+       /* HC OS Owned is bit 0 of USBLEGSUP byte 3. Write only that byte. */
+       writeb(readb(legsup + 3) & ~(XHCI_HC_OS_OWNED >> 24), legsup + 3);
+
+       ctlsts = readl(legsup + XHCI_LEGACY_CONTROL_OFFSET);
+       /* Turn off any enabled SMI */
+       ctlsts &= XHCI_LEGACY_DISABLE_SMI;
+       /* Clear pending SMI events (RW1C) */
+       ctlsts |= XHCI_LEGACY_SMI_EVENTS;
+       writel(ctlsts, legsup + XHCI_LEGACY_CONTROL_OFFSET);
+
+       dev_info(&pdev->dev, "After: USBLEGSUP %08x USBLEGCTLSTS %08x\n",
+               readl(legsup), readl(legsup + XHCI_LEGACY_CONTROL_OFFSET));
+}
+
 static void xhci_pci_shutdown(struct usb_hcd *hcd)
 {
        struct xhci_hcd         *xhci = hcd_to_xhci(hcd);
@@ -954,6 +982,7 @@ static void xhci_pci_shutdown(struct usb_hcd *hcd)
 
        xhci_shutdown(hcd);
        xhci_cleanup_msix(xhci);
+       xhci_pci_release_os_owned(pdev, hcd->regs);
 
        /* Yet another workaround for spurious wakeups at shutdown with HSW */
        if (xhci->quirks & XHCI_SPURIOUS_WAKEUP)

Best Regards,
Niklas
