Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.187.255.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212033;
	b=3uViGvtyTxehtYzL6C8JhAZkozIQNK1uYCDFym9KQa+BAXoiRFQHxrNdo3kbcJSru5G0
	 36gvquKX9BzZYjoAW93QBFmqyhp2pgYpMqCogzIoMiuhSe5V6PdO1hh8474Ufg+wR+NSO
	 mGWhGwykJ0bFWL5bgOqtfPbSHlaDCJYrrMgkVlYeuw89qZCSJ/GolNrSUfepm50gk2Rrq
	 nPFtWDJIC1GCPblfFBEciuu/U1FP41e06h76ILavqzZoGmzsIuVqZCg32ckFHfqPff3Gm
	 NrMBosjxDL/B/ex37DVWnJZQgLomK0QuP3lh671sBhlZvmHbSwhy/oGROBvrjQIDOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XqWZul6myZ/wjKeGVCh3t8RJk8z9Jj3nFZt0CCeA6ps=;
	b=SsjnGJRz/B1Z5QLg7N5HlwvdC9is0DQXehv3FqOtc3Gv8PGvapCx+Y+mCvdrGmrAQxUq
	 OCgUS1uG4+p7V8baEaQm9JG7fUoxyhfGf+TMRXbt9ru9EENb6qey/oVhnZEialqdAX0m5
	 JVTANzxtixKAQTdnGV//BKLxbNsWt1EVx5FUAQD2CAfCDyt4A/n7hcEqgr6YUEffspTvj
	 4a2KCU/pRgFtcrMH4U+58PRZ0h+SqZ36M514KXwsCAlHRxLIGcy2ZYv8mG7TwtjDJzzsQ
	 bbMuTRA/yd9kd/LAQL0FpbgzqUuRbVU2PETm/oDI5k+qJXaRak3THf3EqhffRhqwuXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tum.de;
	spf=pass smtp.mailfrom=tum.de;
	dkim=pass header.d=tum.de header.i=@tum.de header.a=rsa-sha256 header.s=tu-postout21 header.b=nHHnCLxm;
	arc=none smtp.remote-ip=129.187.255.137
Received: from postout1.mail.lrz.de (postout1.mail.lrz.de [129.187.255.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3384606A32D
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 11:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3384606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tum.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tum.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tum.de header.i=@tum.de header.a=rsa-sha256 header.s=tu-postout21 header.b=nHHnCLxm
Received: from lxmhs51.srv.lrz.de (localhost [127.0.0.1])
	by postout1.mail.lrz.de (Postfix) with ESMTP id 4jfbZt2Wf5zyYX;
	Wed,  2 Dec 2026 12:47:02 +0100 (CET)
Authentication-Results: postout.lrz.de (amavis); dkim=pass (2048-bit key)
 reason="pass (just generated, assumed good)" header.d=tum.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tum.de; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:to:to:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=tu-postout21; t=1796212021; bh=XqWZul6myZ/wjKeGVCh3t8RJk8z9Jj
	3nFZt0CCeA6ps=; b=nHHnCLxmlso02WhGxJYq88Ka3aGpfXaPrHA8DssYqBxbH/
	hdafHkObzSDeLS+BF94MlMtkbm5Z9f03IETpaRTA1VQTgn9QL3noLufcjimvGS2F
	1SAV+eDeLjUaSUPTdwKdJdFqHCFqxHZWIJGPBpofpi7qvk8Kl5KvERe+bzXQfYXW
	IXnVz1dE7OPhrCOleSWxrA1Hhukx6eSTCHiv1L28tFCRIGX7VLsskGR70Bi/BJzq
	kRf2Zj2XmG1RSea2i0hzJIPs+wJbVl8vrooI/QYsL5RcxyGHW8z1zVXWLM2seSaj
	fVYgR1CdErxt42Vi8yMg0dQIb6MI1XYiJKyu711A==
X-Virus-Scanned: by amavisd-new at lrz.de in lxmhs51.srv.lrz.de
X-Spam-Flag: NO
X-Spam-Score: -2.868
X-Spam-Level:
Received: from postout1.mail.lrz.de ([127.0.0.1])
 by lxmhs51.srv.lrz.de (lxmhs51.srv.lrz.de [127.0.0.1]) (amavis, port 20024)
 with LMTP id i_3gN-f2CX77; Wed,  2 Dec 2026 12:47:01 +0100 (CET)
Received: from [IPV6:2a02:2455:1b1c:5000:a2c4:f9c8:74:1614] (unknown [IPv6:2a02:2455:1b1c:5000:a2c4:f9c8:74:1614])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by postout1.mail.lrz.de (Postfix) with ESMTPSA id 4jfbZs4fXFzyTf;
	Wed,  2 Dec 2026 12:47:01 +0100 (CET)
Message-ID: <b065dcf1-9dd2-4198-8864-d4aaacf58229@tum.de>
Date: Wed, 2 Dec 2026 12:47:01 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: nSVM: Reject EVENTINJ of #BR/#OF into a 64-bit L2
To: Yosry Ahmed <yosry@kernel.org>
Cc: kvm@vger.kernel.org, seanjc@google.com, pbonzini@redhat.com
References: <20261118133741.1185904-1-manuel.andreas@tum.de>
 <CAO9r8zO480eWUqDA6a-4P_tKv2D9Bd5tKNdG79uUBAVtmT15aw@mail.gmail.com>
 <3aa3966f-3fc5-423e-b44f-007a5db2acc7@tum.de>
 <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
 <845e14de-092e-41ad-9a45-203c79b9189d@tum.de>
 <CAO9r8zM6bZrx1KZLvnG0kqsFcnYtWbaN2Wh=K_F6a5U5xp2HVQ@mail.gmail.com>
Content-Language: en-US
From: Manuel Andreas <manuel.andreas@tum.de>
Autocrypt: addr=manuel.andreas@tum.de; keydata=
 xjMEY9Zx/RYJKwYBBAHaRw8BAQdALWzRzW9a74DX4l6i8VzXGvv72Vz0qfvj9s7bjBD905nN
 Jk1hbnVlbCBBbmRyZWFzIDxtYW51ZWwuYW5kcmVhc0B0dW0uZGU+wokEExYIADEWIQQuSfNX
 11QV6exAUmOqZGwY4LuingUCY9Zx/QIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEKpkbBjgu6Ke
 McQBAPyP530S365I50I5rM2XjH5Hr9YcUQATD5dusZJMDgejAP9T/wUurwQSuRfm1rK8cNcf
 w4wP3+PLvL+J+kuVku93CM44BGPWcf0SCisGAQQBl1UBBQEBB0AmCAf31tLBD5tvtdZ0XX1B
 yGLUAxhgmFskGyPhY8wOKQMBCAfCeAQYFggAIBYhBC5J81fXVBXp7EBSY6pkbBjgu6KeBQJj
 1nH9AhsMAAoJEKpkbBjgu6Kej6YA/RvJdXMjsD5csifolLw53KX0/ElM22SvaGym1+KiiVND
 AQDy+y+bCXI+J713/AwLBsDxTEXmP7Cp49ZqbAu83NnpBQ==
In-Reply-To: <CAO9r8zM6bZrx1KZLvnG0kqsFcnYtWbaN2Wh=K_F6a5U5xp2HVQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

>>>>>> +/*
>>>>>> + * #BR and #OF are invalid in 64-bit mode, but not in compatibility mode,
>>>>>> + * hence the CS.L check. VMRUN ignores EFER.LMA and derives
>>>>>> + * long mode from EFER.LME, CR0.PG and CR4.PAE, so do the same.
>>>>>> + */
>>>>>> +static bool nested_svm_check_event_inj_mode(u32 event_inj,
>>>>>> +                                           struct vmcb_save_area_cached *save)
>>>>>> +{
>>>>>> +       u32 type = event_inj & SVM_EVTINJ_TYPE_MASK;
>>>>>> +       u8 vector = event_inj & SVM_EVTINJ_VEC_MASK;
>>>>>> +
>>>>>> +       if (!(event_inj & SVM_EVTINJ_VALID))
>>>>>> +               return true;
>>>>>> +
>>>>>> +       if (!((save->efer & EFER_LME) && (save->cr0 & X86_CR0_PG) &&
>>>>>> +            (save->cr4 & X86_CR4_PAE) && (save->cs.attrib & SVM_SELECTOR_L_MASK)))
>>>>>
>>>>> Why not check these conditions in nested_svm_event_inj_valid_exept()
>>>>> for BR_VECTOR and OF_VECTOR?
>>>>>
>>>> Thanks for your response!
>>>> As it stands now, we cannot perform the check there since it needs both control
>>>> and save state, and we explicitly don't pass save state to
>>>> nested_vmcb_check_controls(). I documented this in nested_svm_check_event_inj().
>>>>
>>>> Obviously, we could change this and pass save state to
>>>> nested_vmcb_check_controls() and then forward it to
>>>> nested_svm_check_event_inj(), but I figured this was an explicit design decision.
>>>
>>> Actually I think silently using the cached save area (i.e.
>>> svm->nested.save) is wrong. On the nested VMRUN path, it establishes a
>>> subtle dependency on updating the cached save area happening before
>>> nested_vmcb_check_controls(), which is the case today but without an
>>> explicit parameter it's easy to miss the dependency.
>>
>> I'm not sure I understand this, isn't this necessarily the case on the nested
>> VMRUN path since that is called from nested_svm_copy_vmcb12_to_cache(), which
>> always first caches the vmcb12 before performing the consistency checks?
> 
> This is the case for the current implementation. We can do things
> differently, e.g. cache the control area and check it, then cache the
> save area and check it. If you do not explicitly pass the save area to
> nested_vmcb_check_controls(), the dependency is subtle and it can be
> easily broken.
> 
>>
>>> On the restore path (i.e. KVM_SET_NESTED_STATE), it's more complicated
>>> and I think the code is wrong. I don't think the cached save area is
>>> up-to-date at this point. I think the source of truth is vmcb02.
>>>
>>> One way to fix this would be to introduce a boolean like check_gpat in
>>> nested_vmcb_check_save(), together with the save area. Another way
>>> would be to use the fields from vmcb02 in the restore path, which
>>> depends on restoring SREGS before NESTED_STATE (which is kinda already
>>> implicitly the case but not explicitly?).
>>
>> That is true, I missed the fact that the restore path calls into the consistency
>> checking functions in a different manner.
>>> Both options are not great imo.. not sure if it's worth it. What
>>> practical problem are we trying to fix aside from KVM generally trying
>>> to do consistency checks in SW rather than letting a HW VMRUN fail?
>>
>> I'm working on a research project that scrutinizes nested virtualization
>> implementations and amongst other things finds consistency checks that are not
>> enforced by a specific hypervisor.
>> For KVM, this is the only consistency check that is missing (at least on the SVM
>> side of things..).
>>
>> In general, I've found that missing consistency checks quickly lead to invalid
>> vmcs12/vmcb12 instances being accepted by a hypervisor implementation because
>> things often get "repaired" by the time they reach vmcs02/vmcb02, which is then
>> an issue of unfaithful emulation.
>> However, I'm not aware of this being the case here, so it's reasonable if you do
>> not believe this is worth fixing at this point in time.
>>
>> Let me know if you'd like me to have a go at another version of this patch that
>> respects the restore path.
> 
> I agree that missing consistency checks often lead to problems and
> that KVM should generally not rely on hardware to do the consistency
> checks. But it's a tradeoff given the complexity/subtlety of this.
> It's ultimately up to Sean/Paolo whether it's worth the complexity or
> not. It seems a bit too much to be worth it imo.
Then I'll wait and see if they even deem this worth their time :) thanks!

> If we are worried about an invalid vmcb12, we can filter out injected
> #BR/#OF on 64-bit. This won't honor the consistency check, so it's
> arguably a regression from an architectural pov, but it protects KVM
> from the failed VMRUN. I am not sure if that's better than the
> proposal here or the status quo, I am just thinking out loud :)
IMO that would be misguided, since a failed VMRUN itself isn't ever a problem,
so really architectural correctness should be the priority.
